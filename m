From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcon: init at 1.3.0
Date: Fri, 03 Apr 2026 16:14:16 +0000
Message-ID: <505354.rc3033442471@nixpkgs.nixlore.dev>
In-Reply-To: <505354.rc3033276332@nixpkgs.nixlore.dev>
References: <505354@nixpkgs.nixlore.dev> <505354.rc3033276332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505354#discussion_r3033442471
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcon/package.nix b/pkgs/by-name/bc/bcon/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +    hash = "sha256-R5eoqlrIAnZiixvBVJYF2Hg/LcNr/KSlFOqD9BDngh8=";
> +  };
> +
> +  cargoHash = "sha256-4dADjDaGAfnBSdz9RtHHSrBlRR2qmA993OYpvYfpCI0=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    makeWrapper

Resolved by: a38e744798d6ecd5021628f061537cebff99cd72
