From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-migrate: init at 1.0.7; stalwart-migrate-enterprise: init at 1.0.7
Date: Fri, 30 Oct 2026 01:18:58 +0000
Message-ID: <579319.rc4419557720@nixpkgs.nixlore.dev>
In-Reply-To: <579319.patch.beb1444b3714@nixpkgs.nixlore.dev>
References: <579319@nixpkgs.nixlore.dev> <579319.patch.beb1444b3714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579319#discussion_r4419557720
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-migrate/package.nix b/pkgs/by-name/st/stalwart-migrate/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    rustPlatform.bindgenHook
> +  ];
> +
> +  buildNoDefaultFeatures = true;
> +  buildFeatures = [

Checked that this matches https://github.com/stalwartlabs/stalwart-migrate/blob/cb37e01e97ae60e64a3a0de3e5590b68ebfb2179/.github/scripts/build-release.sh#L19
