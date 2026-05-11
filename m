From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {apptainer,singularity}: enable __structuredAttrs
Date: Mon, 11 May 2026 23:28:42 +0000
Message-ID: <519043.rc3222762141@nixpkgs.nixlore.dev>
In-Reply-To: <519043.patch.d4f0bfbdc57a@nixpkgs.nixlore.dev>
References: <519043@nixpkgs.nixlore.dev> <519043.patch.d4f0bfbdc57a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519043#discussion_r3222762141
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/singularity/generic.nix b/pkgs/applications/virtualization/singularity/generic.nix
> @@ -206,15 +207,7 @@ in
> [...]
>  
>    postConfigure = ''
> -    # Code borrowed from pkgs/stdenv/generic/setup.sh configurePhase()
> -
> -    # set to empty if unset
> -    : ''${configureFlags=}
> -
> -    # shellcheck disable=SC2086

And shellcheck is passing?
