From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.aeneas: init at 2026.06.12
Date: Fri, 12 Jun 2026 10:45:57 +0000
Message-ID: <530999.rc3402716960@nixpkgs.nixlore.dev>
In-Reply-To: <530999.patch.ce4a299968e0@nixpkgs.nixlore.dev>
References: <530999@nixpkgs.nixlore.dev> <530999.patch.ce4a299968e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530999#discussion_r3402716960
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/aeneas/default.nix b/pkgs/development/ocaml-modules/aeneas/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  meta = {
> +    description = "Verification toolchain for Rust programs";
> +    homepage = "https://github.com/AeneasVerif/aeneas";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ GaetanLepage ];
> +    mainProgram = "aeneas";
> +    platforms = lib.platforms.all;

buildDunePackage already sets platform so this should be removed
