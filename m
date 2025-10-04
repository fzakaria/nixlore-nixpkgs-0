From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] eaglemode: 0.96.2 -> 0.96.3, modernise
Date: Sat, 04 Oct 2025 13:27:58 +0000
Message-ID: <448527.rc2403974598@nixpkgs.nixlore.dev>
In-Reply-To: <448527.rc2403972590@nixpkgs.nixlore.dev>
References: <448527@nixpkgs.nixlore.dev> <448527.rc2403972590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448527#discussion_r2403974598
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eaglemode/package.nix b/pkgs/by-name/ea/eaglemode/package.nix
> @@ -13,6 +13,7 @@
>    librsvg,
>    glib,
>    gtk2,

Well gtk2 will probably not get removed during this release yet, so i guess we might keep it if you are not sure about the enabling gtk3. Keep in mind that it will get removed at some point though 👀
