From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alfaview: add xcb-util-cursor dependency
Date: Tue, 29 Jul 2025 13:37:21 +0000
Message-ID: <429348.rc2239864553@nixpkgs.nixlore.dev>
In-Reply-To: <429348.patch.0f3f6a9df50f@nixpkgs.nixlore.dev>
References: <429348@nixpkgs.nixlore.dev> <429348.patch.0f3f6a9df50f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429348#discussion_r2239864553
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alfaview/package.nix b/pkgs/by-name/al/alfaview/package.nix
> @@ -21,6 +21,7 @@
>    libgbm,
>    openssl,
>    systemd,
> +  xcb-util-cursor,

but you didn't do anything to the recipe body
