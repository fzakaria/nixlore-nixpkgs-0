From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mustang-cli: init at 2.23.1
Date: Sat, 09 May 2026 18:28:47 +0000
Message-ID: <518374.rc3213677324@nixpkgs.nixlore.dev>
In-Reply-To: <518374.patch.ec29e2cd792f@nixpkgs.nixlore.dev>
References: <518374@nixpkgs.nixlore.dev> <518374.patch.ec29e2cd792f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518374#discussion_r3213677324
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mustang-cli/package.nix b/pkgs/by-name/mu/mustang-cli/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  mvnHash = "sha256-ekSgGKY3OMFAEM3bNByBXrU3tpbDcbJ0fmCTRz7NIkA=";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/share/Mustang-CLI
> +    install -Dm644 Mustang-CLI/target/Mustang-CLI-2.22.1-SNAPSHOT.jar $out/share/Mustang-CLI

why do we have a different version number here? Should we use a glob to reduce maintenance burden?
