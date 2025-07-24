From: "pelikanade" <pelikanade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goldfish: init at 17.11.20
Date: Thu, 24 Jul 2025 06:15:34 +0000
Message-ID: <427863.rc2227527578@nixpkgs.nixlore.dev>
In-Reply-To: <427863.rc2227240184@nixpkgs.nixlore.dev>
References: <427863@nixpkgs.nixlore.dev> <427863.rc2227240184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427863#discussion_r2227527578
X-GitHub-Login: pelikanade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldfish/package.nix b/pkgs/by-name/go/goldfish/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "R7RS-small scheme implementation based on s7 scheme";
> +    homepage = "https://gitee.com/XmacsLabs/goldfish";
> +    license = lib.licenses.asl20;
> +    mainProgram = "goldfish";
> +    platforms = lib.platforms.all;

nope :(

```
❯ nix build .#s7
warning: Git tree '/Users/cmiki/Projects/nixpkgs' is dirty
error: builder for '/nix/store/6882jdi3brplg13wq9i9whaj2k8yssqk-s7-11.5-unstable-2025-07-22.drv' failed with exit code 1;
       last 10 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/mf0mcs1b63vyhm5y45g3c8sx0daskfhg-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > ld: unknown option: -export-dynamic
       > clang: error: linker command failed with exit code 1 (use -v to see invocation)
       For full logs, run:
         nix log /nix/store/6882jdi3brplg13wq9i9whaj2k8yssqk-s7-11.5-unstable-2025-07-22.drv
```
