From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector-blf: init at 2.4.2
Date: Fri, 14 Aug 2026 06:24:02 +0000
Message-ID: <551146.rc3781554051@nixpkgs.nixlore.dev>
In-Reply-To: <551146.patch.5190a5acb04e@nixpkgs.nixlore.dev>
References: <551146@nixpkgs.nixlore.dev> <551146.patch.5190a5acb04e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551146#discussion_r3781554051
X-GitHub-Login: eljamm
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

Why does `pkg-config` need to be in `depsBuildBuild`? is it for cross-compilation? if so, please add a comment to clarify this.
