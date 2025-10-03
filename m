From: "lasantosr" <lasantosr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intelli-shell: 0.2.7 -> 3.2.3
Date: Fri, 03 Oct 2025 15:51:49 +0000
Message-ID: <447785.rc2402448257@nixpkgs.nixlore.dev>
In-Reply-To: <447785.rc2402254107@nixpkgs.nixlore.dev>
References: <447785@nixpkgs.nixlore.dev> <447785.rc2402254107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447785#discussion_r2402448257
X-GitHub-Login: lasantosr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intelli-shell/package.nix b/pkgs/by-name/in/intelli-shell/package.nix
> @@ -33,6 +47,11 @@ rustPlatform.buildRustPackage rec {
>      zlib
>    ];
>  
> +  nativeCheckInputs = [
> +    bash
> +    coreutils
> +  ];

I thought it failed because of this, but it was another issue with the test code. I can safely remove them now, thanks!
