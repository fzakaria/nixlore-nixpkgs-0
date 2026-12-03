From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgt-calc: clean up dependencies and metadata
Date: Thu, 03 Dec 2026 13:01:30 +0000
Message-ID: <596682.rc4785046856@nixpkgs.nixlore.dev>
In-Reply-To: <596682.patch.6a0c6c2348ea@nixpkgs.nixlore.dev>
References: <596682@nixpkgs.nixlore.dev> <596682.patch.6a0c6c2348ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596682#discussion_r4785046856
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cg/cgt-calc/package.nix b/pkgs/by-name/cg/cgt-calc/package.nix
> @@ -44,13 +39,19 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> -    license = lib.licenses.mit;
> +    description = "Calculate UK capital gains tax from broker exports for your HMRC Self Assessment";
> +    homepage = "https://cgt-calc.uk";
> +    changelog = "https://github.com/cgt-calc/capital-gains-calculator/releases/tag/${finalAttrs.src.tag}";
> +    license = with lib.licenses; [
> +      mit
> +      ofl
> +      ogluk30

Please add comments about which part of the codebase are covered by which license.
