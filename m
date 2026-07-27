From: "nettika-cat" <nettika-cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimega: init at 3.0.1
Date: Mon, 27 Jul 2026 04:14:29 +0000
Message-ID: <544060.rc3654355108@nixpkgs.nixlore.dev>
In-Reply-To: <544060.patch.cdaea70f2bcf@nixpkgs.nixlore.dev>
References: <544060@nixpkgs.nixlore.dev> <544060.patch.cdaea70f2bcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544060#discussion_r3654355108
X-GitHub-Login: nettika-cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/minimega/package.nix b/pkgs/by-name/mi/minimega/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  makeWrapper,
> +  libpcap,
> +  libnl,
> +}:
> +buildGoModule (finalAttrs: {
> +  pname = "minimega";
> +  version = "3.0.1";
> +  rev = "1fe073faa4eceb6056de1bc400fd782c0e40c164";

Is `rev` attribute needed? It doesn't seem to be used in the src FOD. If so, please add a comment why
