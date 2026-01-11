From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.fava: 1.30.7 -> 1.30.9
Date: Sun, 11 Jan 2026 20:55:46 +0000
Message-ID: <476644.c3735800656@nixpkgs.nixlore.dev>
In-Reply-To: <476644@nixpkgs.nixlore.dev>
References: <476644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476644#issuecomment-3735800656
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
fava-frontend> npm warn Unknown env config "nodedir". This will stop working in the next major version of npm.
fava-frontend> npm warn Unknown env config "platform". This will stop working in the next major version of npm.
fava-frontend> npm warn Unknown env config "arch". This will stop working in the next major version of npm.
fava-frontend> rebuilt dependencies successfully
fava-frontend> patching script interpreter paths in node_modules
fava-frontend> Finished npmConfigHook
fava-frontend> Running phase: updateAutotoolsGnuConfigScriptsPhase
fava-frontend> Running phase: configurePhase
fava-frontend> no configure script, doing nothing
fava-frontend> Running phase: buildPhase
fava-frontend> Executing npmBuildHook
fava-frontend> npm warn Unknown env config "nodedir". This will stop working in the next major version of npm.
fava-frontend> npm warn Unknown env config "platform". This will stop working in the next major version of npm.
fava-frontend> npm warn Unknown env config "arch". This will stop working in the next major version of npm.
fava-frontend> 
fava-frontend> > fava@1.0.0 build
fava-frontend> > node build.ts
fava-frontend> 
fava-frontend> starting build, dev=false, watch=false
fava-frontend> finished build
fava-frontend> Finished npmBuildHook
fava-frontend> Running phase: installPhase
fava-frontend> Running phase: fixupPhase
fava-frontend> shrinking RPATHs of ELF executables and libraries in /nix/store/p45bar2dwzxqdfwazafpaw4480h1c47i-fava-frontend-1.30.9
fava-frontend> shrinking /nix/store/p45bar2dwzxqdfwazafpaw4480h1c47i-fava-frontend-1.30.9/frontend/node_modules/@esbuild/linux-x64/bin/esbuild
fava-frontend> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
fava-frontend> shrinking /nix/store/p45bar2dwzxqdfwazafpaw4480h1c47i-fava-frontend-1.30.9/frontend/node_modules/esbuild/bin/esbuild
fava-frontend> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
fava-frontend> checking for references to /build/ in /nix/store/p45bar2dwzxqdfwazafpaw4480h1c47i-fava-frontend-1.30.9...
fava-frontend> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
fava-frontend> patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
fava-frontend> patching script interpreter paths in /nix/store/p45bar2dwzxqdfwazafpaw4480h1c47i-fava-frontend-1.30.9
error: Cannot build '/nix/store/pv2v5md0ha2mvzxrwshwrsnbzdk77ynz-python3.13-fava-1.30.9.drv'.
```
