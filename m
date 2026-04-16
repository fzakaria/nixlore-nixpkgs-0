From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastmcp: 3.2.3 -> 3.2.4
Date: Thu, 16 Apr 2026 12:58:46 +0000
Message-ID: <510339.rc3093336935@nixpkgs.nixlore.dev>
In-Reply-To: <510339.patch.7228a0c5f8a9@nixpkgs.nixlore.dev>
References: <510339@nixpkgs.nixlore.dev> <510339.patch.7228a0c5f8a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510339#discussion_r3093336935
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastmcp/default.nix b/pkgs/development/python-modules/fastmcp/default.nix
> @@ -186,9 +233,12 @@ buildPythonPackage (finalAttrs: {
> [...]
> -    homepage = "https://github.com/jlowin/fastmcp";
> +    changelog = "https://github.com/PrefectHQ/fastmcp/releases/tag/${finalAttrs.src.tag}";
> +    homepage = "https://github.com/PrefectHQ/fastmcp";
>      license = lib.licenses.asl20;
> -    maintainers = with lib.maintainers; [ GaetanLepage ];
> +    maintainers = with lib.maintainers; [
> +      GaetanLepage
> +      squat

Adding myself since I gained quite some familiarity with the project through this contribution and also made lots of modifications/patches that may require future involvement/debugging support
