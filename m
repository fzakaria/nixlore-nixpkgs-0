From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xit: init at 0-unstable-2026-10-03
Date: Thu, 04 Jun 2026 20:40:50 +0000
Message-ID: <517746.rc3358762401@nixpkgs.nixlore.dev>
In-Reply-To: <517746.rc3219063940@nixpkgs.nixlore.dev>
References: <517746@nixpkgs.nixlore.dev> <517746.rc3219063940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517746#discussion_r3358762401
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xi/xit/package.nix b/pkgs/by-name/xi/xit/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  pname = "xit";
> +  version = "unstable-2026-05-05";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "xit-vcs";
> +    repo = finalAttrs.pname;

There's still one @philocalyst
