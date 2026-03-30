From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.foundrytools: init at 0.1.5
Date: Mon, 30 Mar 2026 22:04:05 +0000
Message-ID: <483275.rc3012419239@nixpkgs.nixlore.dev>
In-Reply-To: <483275.rc2900687146@nixpkgs.nixlore.dev>
References: <483275@nixpkgs.nixlore.dev> <483275.rc2900687146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483275#discussion_r3012419239
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/foundrytools/default.nix b/pkgs/development/python-modules/foundrytools/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ufolib2,
> +  fetchFromGitHub,
> +  ufo-extractor,
> +  pytestCheckHook,
> +}:
> +buildPythonPackage (finalAttrs: {
> +  pname = "foundrytools";
> +  version = "0.1.5"; # NEWER AVAILABLE: 0.1.6

Ok, then we should update it, but this can be done in another PR.
Just drop the `# NEWER AVAILABLE: 0.1.6` comment.
