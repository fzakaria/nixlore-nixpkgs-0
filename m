From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibrePlugins: init
Date: Sat, 17 Jan 2026 21:11:12 +0000
Message-ID: <481145.rc2701581513@nixpkgs.nixlore.dev>
In-Reply-To: <481145.patch.55f25149b0ea@nixpkgs.nixlore.dev>
References: <481145@nixpkgs.nixlore.dev> <481145.patch.55f25149b0ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481145#discussion_r2701581513
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre-plugins/default.nix b/pkgs/applications/misc/calibre-plugins/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +        platforms = lib.concatMap (
> +          platform:
> +          if platform == "linux" then
> +            lib.platforms.linux
> +          else if platform == "osx" then
> +            lib.platforms.darwin
> +          else if platform == "windows" then
> +            lib.platforms.windows

Apparently this is a thing. And `lib.platforms.all` does not include windows xd
