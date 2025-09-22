From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] movit: 1.7.1 -> 1.7.2
Date: Mon, 22 Sep 2025 12:18:23 +0000
Message-ID: <443892.c3318652446@nixpkgs.nixlore.dev>
In-Reply-To: <443892@nixpkgs.nixlore.dev>
References: <443892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443892#issuecomment-3318652446
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443892`
Commit: [`0d20243eb6494389d34ba0ec613e5d5eca3f742b`](https://github.com/NixOS/nixpkgs/commit/0d20243eb6494389d34ba0ec613e5d5eca3f742b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0d20243eb6494389d34ba0ec613e5d5eca3f742b..pull/443892/head))
Merge: [`34a60f0e40bf8641e2bee19cc9eb9711defaef5a`](https://github.com/NixOS/nixpkgs/commit/34a60f0e40bf8641e2bee19cc9eb9711defaef5a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/17914773311

---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

- flowblade
- hikounomizu
- kdePackages.kdenlive
- kdePackages.kdenlive.debug
- kdePackages.kdenlive.dev
- kdePackages.kdenlive.devtools
- kdePackages.mlt (qt6Packages.mlt)
- kdePackages.mlt.dev (qt6Packages.mlt.dev)
- krita
- krita-plugin-gmic
- libsForQt5.mlt (plasma5Packages.mlt)
- libsForQt5.mlt.dev (plasma5Packages.mlt.dev)
- mlt
- mlt.dev
- movit
- movit.dev
- python312Packages.mlt
- python312Packages.mlt.dev
- python313Packages.mlt
- python313Packages.mlt.dev
- shotcut
- synfigstudio

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- flowblade
- hikounomizu
- kdePackages.kdenlive
- kdePackages.kdenlive.debug
- kdePackages.kdenlive.dev
- kdePackages.kdenlive.devtools
- kdePackages.mlt (qt6Packages.mlt)
- kdePackages.mlt.dev (qt6Packages.mlt.dev)
- krita
- krita-plugin-gmic
- libsForQt5.mlt (plasma5Packages.mlt)
- libsForQt5.mlt.dev (plasma5Packages.mlt.dev)
- mlt
- mlt.dev
- movit
- movit.dev
- python312Packages.mlt
- python312Packages.mlt.dev
- python313Packages.mlt
- python313Packages.mlt.dev
- shotcut
- synfigstudio

---
### `x86_64-darwin` (sandbox = false)

  :x: 14 packages failed to build:

- hikounomizu
- kdePackages.mlt (qt6Packages.mlt)
- kdePackages.mlt.dev (qt6Packages.mlt.dev)
- libsForQt5.mlt (plasma5Packages.mlt)
- libsForQt5.mlt.dev (plasma5Packages.mlt.dev)
- mlt
- mlt.dev
- movit
- movit.dev
- python312Packages.mlt
- python312Packages.mlt.dev
- python313Packages.mlt
- python313Packages.mlt.dev
- synfigstudio

---

Error logs: `x86_64-darwin`

movit
<pre>unpacking source archive /nix/store/3szba4pznrrs6flqfkbrd6hcm6q2chdy-movit-1.7.2.tar.gz
source root is movit-1.7.2
setting SOURCE_DATE_EPOCH to timestamp 1757183466 of file &quot;movit-1.7.2/configure&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
fixing libtool script ./ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#! /bin/sh&quot; to &quot;/nix/store/8sr7hb39in8j6150vfw4jgrfzmw0g7nh-bash-5.3p3/bin/sh&quot;
configure flags: --disable-static --prefix=/nix/store/5m5qdqf2p185nasyc64c52ls5w1kg0zs-movit-1.7.2 --bindir=/nix/store/5m5qdqf2p185nasyc64c52ls5w1kg0zs-movit-1.7.2/bin --sbindir=/nix/store/5m5qdqf2p185nasyc64c52ls5w1kg0zs-movit-1.7.2/sbin --includedir=/nix/store/9929gzlggx6fpn5cwk16kk6bscv19pib-movit-1.7.2-dev/include --mandir=/nix/store/5m5qdqf2p185nasyc64c52ls5w1kg0zs-movit-1.7.2/share/man --infodir=/nix/store/5m5qdqf2p185nasyc64c52ls5w1kg0zs-movit-1.7.2/share/info --docdir=/nix/store/5m5qdqf2p185nasyc64c52ls5w1kg0zs-movit-1.7.2/share/doc/movit --libdir=/nix/store/5m5qdqf2p185nasyc64c52ls5w1kg0zs-movit-1.7.2/lib --libexecdir=/nix/store/5m5qdqf2p185nasyc64c52ls5w1kg0zs-movit-1.7.2/libexec --localedir=/nix/store/5m5qdqf2p185nasyc64c52ls5w1kg0zs-movit-1.7.2/share/locale
checking build system type... i386-apple-darwin24.6.0
checking host system type... i386-apple-darwin24.6.0
checking how to print strings... printf
checking for gcc... clang
checking whether the C compiler works... no
configure: error: in &#x27;/nix/build/nix-build-movit-1.7.2.drv-7443-3522069421/movit-1.7.2&#x27;:
configure: error: C compiler cannot create executables
See &#x27;config.log&#x27; for more details</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 14 packages failed to build:

- hikounomizu
- kdePackages.mlt (qt6Packages.mlt)
- kdePackages.mlt.dev (qt6Packages.mlt.dev)
- libsForQt5.mlt (plasma5Packages.mlt)
- libsForQt5.mlt.dev (plasma5Packages.mlt.dev)
- mlt
- mlt.dev
- movit
- movit.dev
- python312Packages.mlt
- python312Packages.mlt.dev
- python313Packages.mlt
- python313Packages.mlt.dev
- synfigstudio

---

Error logs: `aarch64-darwin`

movit
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
fixing libtool script ./ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#! /bin/sh&quot; to &quot;/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/sh&quot;
configure flags: --disable-static --prefix=/nix/store/ygly1wqmginbndqzgl1iqiji2s8smcwp-movit-1.7.2 --bindir=/nix/store/ygly1wqmginbndqzgl1iqiji2s8smcwp-movit-1.7.2/bin --sbindir=/nix/store/ygly1wqmginbndqzgl1iqiji2s8smcwp-movit-1.7.2/sbin --includedir=/nix/store/4mx7ym5apg428yvaiha6w16i5bh23n8z-movit-1.7.2-dev/include --mandir=/nix/store/ygly1wqmginbndqzgl1iqiji2s8smcwp-movit-1.7.2/share/man --infodir=/nix/store/ygly1wqmginbndqzgl1iqiji2s8smcwp-movit-1.7.2/share/info --docdir=/nix/store/ygly1wqmginbndqzgl1iqiji2s8smcwp-movit-1.7.2/share/doc/movit --libdir=/nix/store/ygly1wqmginbndqzgl1iqiji2s8smcwp-movit-1.7.2/lib --libexecdir=/nix/store/ygly1wqmginbndqzgl1iqiji2s8smcwp-movit-1.7.2/libexec --localedir=/nix/store/ygly1wqmginbndqzgl1iqiji2s8smcwp-movit-1.7.2/share/locale
checking build system type... aarch64-apple-darwin24.6.0
checking host system type... aarch64-apple-darwin24.6.0
checking how to print strings... printf
checking for gcc... clang
checking whether the C compiler works... no
configure: error: in &#x27;/nix/build/nix-build-movit-1.7.2.drv-3657-1014546106/movit-1.7.2&#x27;:
configure: error: C compiler cannot create executables
See &#x27;config.log&#x27; for more details</pre>
