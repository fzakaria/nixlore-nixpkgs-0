From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xit: init at 0-unstable-2026-10-03
Date: Thu, 04 Jun 2026 20:48:33 +0000
Message-ID: <517746.rc3358810988@nixpkgs.nixlore.dev>
In-Reply-To: <517746.rc3219063940@nixpkgs.nixlore.dev>
References: <517746@nixpkgs.nixlore.dev> <517746.rc3219063940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517746#discussion_r3358810988
X-GitHub-Login: philocalyst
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

got it :)
