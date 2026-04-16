From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastmcp: 3.2.3 -> 3.2.4
Date: Thu, 16 Apr 2026 13:16:09 +0000
Message-ID: <510339.rc3093443880@nixpkgs.nixlore.dev>
In-Reply-To: <510339.rc3093336935@nixpkgs.nixlore.dev>
References: <510339@nixpkgs.nixlore.dev> <510339.rc3093336935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510339#discussion_r3093443880
X-GitHub-Login: GaetanLepage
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

This needs to happen in a dedicated commit: `python3Packages.fastmcp: add squat to maintainers`.
