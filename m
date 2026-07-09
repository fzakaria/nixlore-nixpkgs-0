From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] checkPhaseThreadLimitHook: rename from openmpCheckPhaseHook, set more thread env vars
Date: Thu, 09 Jul 2026 22:20:31 +0000
Message-ID: <539853.rc3555173948@nixpkgs.nixlore.dev>
In-Reply-To: <539853.rc3555132419@nixpkgs.nixlore.dev>
References: <539853@nixpkgs.nixlore.dev> <539853.rc3555132419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539853#discussion_r3555173948
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blis/package.nix b/pkgs/by-name/bl/blis/package.nix
> @@ -36,6 +42,10 @@ stdenv.mkDerivation (finalAttrs: {
>      python3
>    ];
>  
> +  propagatedNativeBuildInputs = [
> +    checkPhaseThreadLimitHook

That would duplicate the documentation of the hook, wouldn't it?
