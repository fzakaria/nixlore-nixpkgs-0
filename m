From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spectral-mic: init at 0.8.0
Date: Sat, 18 Jul 2026 16:54:44 +0000
Message-ID: <540834.rc3608782783@nixpkgs.nixlore.dev>
In-Reply-To: <540834.patch.2597a6b7e5f4@nixpkgs.nixlore.dev>
References: <540834@nixpkgs.nixlore.dev> <540834.patch.2597a6b7e5f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540834#discussion_r3608782783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spectral-mic/package.nix b/pkgs/by-name/sp/spectral-mic/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    hash = "sha256-y0b1ldey/tyQbe4bM2iFqoW8x7IVU73w175VVUezSMw=";
> +  };
> +
> +  cargoHash = "sha256-bgRTWtqq066dSQ6rvjmKS1UVvyYIRucggPyp0n7XX1A=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    clang

Isn't this in the stdenv for buildRustPackage?
