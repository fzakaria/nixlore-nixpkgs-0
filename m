From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.{compiler,packages}.microhs: init at 0.15.4.0
Date: Sat, 21 Mar 2026 00:07:20 +0000
Message-ID: <460845.rc2968469191@nixpkgs.nixlore.dev>
In-Reply-To: <460845.rc2596428841@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev> <460845.rc2596428841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845#discussion_r2968469191
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/microhs/boot.nix b/pkgs/development/compilers/microhs/boot.nix
> @@ -0,0 +1,49 @@
> [...]
> +    $out/bin/mhs --version
> +  '';
> +
> +  passthru = {
> +    isMhs = true;
> +    isHugs = true;
> +  };
> +}

```
nix-repl> legacyPackages.x86_64-linux.haskell.compiler.microhs-boot.meta
{
  available = true;
  broken = false;
  description = "Small compiler for Haskell";
  homepage = "https://github.com/augustss/MicroHs";
  identifiers = { ... };
  insecure = false;
  license = { ... };
  longDescription = "A compiler for an extended subset of Haskell 2010.\nThe compiler translates to combinators and can compile itself.\n";
  mainProgram = "mhs";
  maintainers = [ ... ];
  maintainersPosition = { ... };
  name = "microhs-0.15.3.0";
  outputsToInstall = [ ... ];
  platforms = [ ... ];
  position = "/nix/store/jrcxdcag39g24xwx6nalv69l39xj7y1w-source/pkgs/development/compilers/microhs/common.nix:47";
  unfree = false;
  unsupported = false;
}
```
