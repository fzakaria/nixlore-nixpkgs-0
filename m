From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] surge-XT: fix build; add build options, mrtnvgr to maintainers; no with lib; in meta
Date: Mon, 03 Nov 2025 02:54:22 +0000
Message-ID: <455919.rc2485200344@nixpkgs.nixlore.dev>
In-Reply-To: <455919.rc2484897644@nixpkgs.nixlore.dev>
References: <455919@nixpkgs.nixlore.dev> <455919.rc2484897644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455919#discussion_r2485200344
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
> @@ -27,6 +27,23 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-4b0H3ZioiXFc4KCeQReobwQZJBl6Ep2/8JlRIwvq/hQ=";
>    };
>  
> +  patches = [
> +    # NOTE: merged in upstream, remove on package update
> +    #     (https://github.com/surge-synthesizer/surge/pull/8202)
> +    ./clap-option.diff
> +  ];

No, that's okay. Learning is fun 😊
