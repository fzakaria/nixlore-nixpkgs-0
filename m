From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esh: 0.1.1 -> 0.3.2
Date: Mon, 18 May 2026 18:05:25 +0000
Message-ID: <516334.rc3261004204@nixpkgs.nixlore.dev>
In-Reply-To: <516334.rc3253392804@nixpkgs.nixlore.dev>
References: <516334@nixpkgs.nixlore.dev> <516334.rc3253392804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516334#discussion_r3261004204
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esh/package.nix b/pkgs/by-name/es/esh/package.nix
> @@ -34,13 +34,26 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    postPatch = ''
> -    patchShebangs .
> +    patchShebangs esh
> +    patchShebangs tests/*.t
> +    patchShebangs tests/run-tests
> +    patchShebangs tests/diff-test

thank you. i initially thought i needed these. removed and still works.
