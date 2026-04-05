From: "preArcMed821" <preArcMed821@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wlctl: init at 0.1.5
Date: Sun, 05 Apr 2026 19:42:41 +0000
Message-ID: <506913.rc3037271495@nixpkgs.nixlore.dev>
In-Reply-To: <506913.rc3037177380@nixpkgs.nixlore.dev>
References: <506913@nixpkgs.nixlore.dev> <506913.rc3037177380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506913#discussion_r3037271495
X-GitHub-Login: preArcMed821
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wlctl/package.nix b/pkgs/by-name/wl/wlctl/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    hash = "sha256-omeRIERhax7lmBYcjKm2Vp32yTKvnkOEAgMhRL4/uUY=";
> +  };
> +
> +  cargoHash = "sha256-8LTC5fRdwyXZD8EUz2gR0GTaZuldUTYF/WgAfpMsguM=";
> +
> +  postPatch = ''
> +    rm .cargo/config.toml
> +  '';

@acid-bong I generated the package.nix from the impala package so brought this through. I will remove if not needed
