From: "daneov" <daneov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.kenjutu: init at 0.2.4
Date: Fri, 31 Jul 2026 09:13:23 +0000
Message-ID: <547493.rc3689352543@nixpkgs.nixlore.dev>
In-Reply-To: <547493.rc3687203969@nixpkgs.nixlore.dev>
References: <547493@nixpkgs.nixlore.dev> <547493.rc3687203969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547493#discussion_r3689352543
X-GitHub-Login: daneov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/kenjutu-bin/package.nix b/pkgs/by-name/ke/kenjutu-bin/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    rev = "606cb3a779c2889d368aa7cca10d0c078c1b4080";
> +    hash = "sha256-6jeldVdHZFsDRzersREn0Ktio0pkgIkIEQQZYRXfo0E=";
> +  };
> +  cargoToml = builtins.fromTOML (builtins.readFile "${src}/Cargo.toml");
> +
> +in
> +rustPlatform.buildRustPackage {
> +  pname = "kenjutu-bin";

I wasn't sure what to call it because of the 2 binaries being present. In the meantime I now only link the 1 binary that is needed, so that made naming a bit more straightforward. Naming is just hard.
