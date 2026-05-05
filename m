From: "HigherOrderLogic" <HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lute: init at 1.0.0
Date: Tue, 05 May 2026 16:51:50 +0000
Message-ID: <511134.rc3190161218@nixpkgs.nixlore.dev>
In-Reply-To: <511134.patch.6cd2088d0019@nixpkgs.nixlore.dev>
References: <511134@nixpkgs.nixlore.dev> <511134.patch.6cd2088d0019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511134#discussion_r3190161218
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lute/package.nix b/pkgs/by-name/lu/lute/package.nix
> @@ -0,0 +1,196 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +
> +    # Luthier invokes git to fetch version
> +    gitMinimal

Does this actually do anything? Iirc the tarball Nix downloads (and consequently the build environment) doesnt have any Git info such as commits and tags.
