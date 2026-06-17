From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: fix build failure
Date: Wed, 17 Jun 2026 21:46:30 +0000
Message-ID: <531166.c4735828460@nixpkgs.nixlore.dev>
In-Reply-To: <531166@nixpkgs.nixlore.dev>
References: <531166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531166#issuecomment-4735828460
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 531166`
Commit: `b527cf489200080c48dbc697589725c6b9214c6e`

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- apptainer
- apptainer-overriden-nixos
- python314Packages.sss

  :white_check_mark: 11 packages built:

- apkg
- autofs5
- fakeroot
- freeipa
- hylafaxplus
- python313Packages.sss
- singularity
- singularity-overriden-nixos
- sssd
- udocker
- waydroid-helper

---

apptainer
<pre> GEN /build/source/scripts/go-test
make: Leaving directory &#x27;/build/source/builddir&#x27;
buildPhase completed in 3 minutes 58 seconds
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
/nix/store/9li643lgmpk7yz977n2c8wgknijni5df-stdenv-linux/setup: line 1769: getGoDirs: command not found
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
make: Entering directory &#x27;/build/source/builddir&#x27;
 INSTALL /nix/store/5jz43dyhxqn7kxyv0yk803ip38rc45kv-apptainer-1.5.0/bin/apptainer
 INSTALL /nix/store/5jz43dyhxqn7kxyv0yk803ip38rc45kv-apptainer-1.5.0/bin/singularity
 INSTALL /nix/store/5jz43dyhxqn7kxyv0yk803ip38rc45kv-apptainer-1.5.0/share/bash-completion/completions/apptainer
 INSTALL /nix/store/5jz43dyhxqn7kxyv0yk803ip38rc45kv-apptainer-1.5.0/share/bash-completion/completions/singularity
 INSTALL /nix/store/5jz43dyhxqn7kxyv0yk803ip38rc45kv-apptainer-1.5.0/etc/apptainer/apptainer.conf
 INSTALL /nix/store/5jz43dyhxqn7kxyv0yk803ip38rc45kv-apptainer-1.5.0/etc/apptainer/remote.yaml
 INSTALL /nix/store/5jz43dyhxqn7kxyv0yk803ip38rc45kv-apptainer-1.5.0/share/man/man1
make: *** No rule to make target &#x27;/build/source/builddir/cni/bridge&#x27;, needed by &#x27;/nix/store/5jz43dyhxqn7kxyv0yk803ip38rc45kv-apptainer-1.5.0/libexec/apptainer/cni/dhcp&#x27;.  Stop.
make: Leaving directory &#x27;/build/source/builddir&#x27;</pre>

apptainer-overriden-nixos
<pre>cmd/internal/goobj.(*Reloc).Sym(...)
	cmd/internal/goobj/objfile.go:401
cmd/link/internal/loader.Reloc.Sym(...)
	cmd/link/internal/loader/loader.go:62
cmd/link/internal/ld.decodeRelocSym(0x21a873b75100?, 0x7256e008?, 0xae?, 0x0?)
	cmd/link/internal/ld/decodesym.go:94 +0x78
cmd/link/internal/ld.decodetypeName(0x21a87256e008, 0x1b53f0?, 0x21a87256e008?, 0x21a873a4f580?)
	cmd/link/internal/ld/decodesym.go:99 +0x20
cmd/link/internal/ld.(*deadcodePass).decodeIfaceMethod(0x21a872593650?, 0x21a87256e008, 0x591000, 0x6f202, 0x68)
	cmd/link/internal/ld/deadcode.go:533 +0xa8
cmd/link/internal/ld.(*deadcodePass).flood(0x21a872593650)
	cmd/link/internal/ld/deadcode.go:242 +0x3e0
cmd/link/internal/ld.deadcode(0x21a872624200)
	cmd/link/internal/ld/deadcode.go:447 +0x64
cmd/link/internal/ld.Main(_, {0x10, 0x20, 0x1, 0x1f, 0x1e, 0x7c00000, {0x0, 0x0, 0x0}, ...})
	cmd/link/internal/ld/main.go:372 +0x1214
main.main()
	cmd/link/main.go:72 +0xe08
make: *** [Makefile:189: /build/source/builddir/apptainer] Error 1
make: Leaving directory &#x27;/build/source/builddir&#x27;</pre>
