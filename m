From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] eaglemode: 0.96.2 -> 0.96.3, modernise
Date: Sat, 04 Oct 2025 13:22:04 +0000
Message-ID: <448527.rc2403972590@nixpkgs.nixlore.dev>
In-Reply-To: <448527.patch.682274cb0c39@nixpkgs.nixlore.dev>
References: <448527@nixpkgs.nixlore.dev> <448527.patch.682274cb0c39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448527#discussion_r2403972590
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/eaglemode/package.nix b/pkgs/by-name/ea/eaglemode/package.nix
> @@ -13,6 +13,7 @@
>    librsvg,
>    glib,
>    gtk2,

You left over `gtk2`! Is it still used or can we remove it?
