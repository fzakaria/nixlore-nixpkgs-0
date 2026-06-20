From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfoam: init at 2512
Date: Sat, 20 Jun 2026 16:50:52 +0000
Message-ID: <524003.rc3447029937@nixpkgs.nixlore.dev>
In-Reply-To: <524003.rc3422619016@nixpkgs.nixlore.dev>
References: <524003@nixpkgs.nixlore.dev> <524003.rc3422619016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524003#discussion_r3447029937
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam-unwrapped/package.nix b/pkgs/by-name/op/openfoam-unwrapped/package.nix
> @@ -0,0 +1,138 @@
> [...]
> +    OUT_DIR="$out/opt/OpenFOAM-${attr.version}"
> +
> +    mkdir -p "$OUT_DIR"
> +    cp -r . "$OUT_DIR"
> +
> +    runHook postInstall
> +  '';
> +

Cool
