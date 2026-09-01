From: "ITGourmand" <ITGourmand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imageglass: init at 10.0.5.825
Date: Tue, 01 Sep 2026 08:24:14 +0000
Message-ID: <556549.rc3902204167@nixpkgs.nixlore.dev>
In-Reply-To: <556549.rc3897841755@nixpkgs.nixlore.dev>
References: <556549@nixpkgs.nixlore.dev> <556549.rc3897841755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556549#discussion_r3902204167
X-GitHub-Login: ITGourmand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imageglass/package.nix b/pkgs/by-name/im/imageglass/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "d2phap";
> +    repo = "ImageGlass";
> +    rev = finalAttrs.version;

Done!
