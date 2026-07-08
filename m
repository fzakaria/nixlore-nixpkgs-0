From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flux-build: init at 3.0.10
Date: Wed, 08 Jul 2026 21:41:44 +0000
Message-ID: <440282.rc3547424260@nixpkgs.nixlore.dev>
In-Reply-To: <440282.patch.95d4c6bc0b9b@nixpkgs.nixlore.dev>
References: <440282@nixpkgs.nixlore.dev> <440282.patch.95d4c6bc0b9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440282#discussion_r3547424260
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flux-build/package.nix b/pkgs/by-name/fl/flux-build/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "flux-build";
> +  version = "3.0.10";
> +

```suggestion

  __structuredAttrs = true;

```
Seems this is required for new packages.
