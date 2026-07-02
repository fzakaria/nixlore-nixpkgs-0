From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gopodder: init at 1.2.1
Date: Thu, 02 Jul 2026 23:08:49 +0000
Message-ID: <537614.c4871187045@nixpkgs.nixlore.dev>
In-Reply-To: <537614@nixpkgs.nixlore.dev>
References: <537614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537614#issuecomment-4871187045
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537614`
Commit: `5bb57c8d2caab2758722c4c220b152207d1fac0c`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gopodder

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gopodder

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- gopodder

---

gopodder
<pre>structuredAttrs is enabled
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/gfahym7whj51qclc4p3n9039vlnln4da-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage ./cmd/gopodder
# github.com/cbrgm/gopodder/cmd/gopodder
/nix/store/kyai650rrywrzflnwda9mbk2c2j9w68r-go-1.26.4/share/go/pkg/tool/darwin_arm64/link: running clang failed: exit status 1
/nix/store/qndx79izh6lanm535xj9pbayy6j8fz5n-clang-wrapper-21.1.8/bin/clang -arch arm64 -Wl,-S -Wl,-x -o $WORK/b001/exe/a.out -Qunused-arguments /nix/var/nix/builds/nix-6999-1039614376/go-link-499931196/go.o /nix/var/nix/builds/nix-6999-1039614376/go-link-499931196/000000.o /nix/var/nix/builds/nix-6999-1039614376/go-link-499931196/000001.o /nix/var/nix/builds/nix-6999-1039614376/go-link-499931196/000002.o /nix/var/nix/builds/nix-6999-1039614376/go-link-499931196/000003.o /nix/var/nix/builds/nix-6999-1039614376/go-link-499931196/000004.o /nix/var/nix/builds/nix-6999-1039614376/go-link-499931196/000005.o /nix/var/nix/builds/nix-6999-1039614376/go-link-499931196/000006.o /nix/var/nix/builds/nix-6999-1039614376/go-link-499931196/000007.o /nix/var/nix/builds/nix-6999-1039614376/go-link-499931196/000008.o /nix/var/nix/builds/nix-6999-1039614376/go-link-499931196/000009.o /nix/var/nix/builds/nix-6999-1039614376/go-link-499931196/000010.o /nix/var/nix/builds/nix-6999-1039614376/go-link-499931196/000011.o /nix/var/nix/builds/nix-6999-1039614376/go-link-499931196/000012.o -lresolv -O2 -g -O2 -g -framework CoreFoundation -framework CoreFoundation -framework Security -static
ld: library not found for -lcrt0.o
clang: error: linker command failed with exit code 1 (use -v to see invocation)</pre>
