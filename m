From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] koboldcpp: refactor, 1.119 -> 1.124
Date: Sun, 23 Aug 2026 18:59:48 +0000
Message-ID: <537338.rc3839329482@nixpkgs.nixlore.dev>
In-Reply-To: <537338.patch.c35a372aa83b@nixpkgs.nixlore.dev>
References: <537338@nixpkgs.nixlore.dev> <537338.patch.c35a372aa83b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537338#discussion_r3839329482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -368,7 +420,13 @@ effectiveStdenv.mkDerivation (finalAttrs: {
> [...]
> -    license = with lib.licenses; [ agpl3Only ] ++ lib.optional cublasSupport nvidiaCudaRedist;
> +    license =
> +      with lib.licenses;
> +      [
> +        agpl3Only
> +        mit
> +      ]
> +      ++ lib.optional cublasSupport nvidiaCudaRedist;

The formatting change here should be done in the comment that added the license.
