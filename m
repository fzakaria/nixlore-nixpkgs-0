From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-system-tools: init at 1.4.0
Date: Sat, 11 Oct 2025 02:59:21 +0000
Message-ID: <444748.rc2422431996@nixpkgs.nixlore.dev>
In-Reply-To: <444748.rc2422428311@nixpkgs.nixlore.dev>
References: <444748@nixpkgs.nixlore.dev> <444748.rc2422428311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444748#discussion_r2422431996
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/tt-system-tools/package.nix b/pkgs/by-name/tt/tt-system-tools/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''

That script & service look like it would be nice to have but might be problematic on NixOS systems.
