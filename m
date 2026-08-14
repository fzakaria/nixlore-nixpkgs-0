From: "AhmedAmrNabil" <AhmedAmrNabil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector-blf: init at 2.4.2
Date: Fri, 14 Aug 2026 12:15:40 +0000
Message-ID: <551146.rc3783535377@nixpkgs.nixlore.dev>
In-Reply-To: <551146.rc3781554051@nixpkgs.nixlore.dev>
References: <551146@nixpkgs.nixlore.dev> <551146.rc3781554051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551146#discussion_r3783535377
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vector-blf/package.nix b/pkgs/by-name/ve/vector-blf/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    hash = "sha256-KtAvSkDs8/ZvZ9r0EjQIstMa4RHOdKDDE+ia4hGP8aA=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  depsBuildBuild = [ pkg-config ];

I removed it, I copied a pattern I had with another package that had `wayland-scanner` and with `strictDeps = true;`, it won't work unless pkg-config is in `depsBuildBuild`
