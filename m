From: "frantathefranta" <frantathefranta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: d2: libgbm in buildInputs without isLinux guard causes evaluation failure on aarch64-darwin
Date: Tue, 16 Jun 2026 12:36:45 +0000
Message-ID: <515101.c4718798111@nixpkgs.nixlore.dev>
In-Reply-To: <515101@nixpkgs.nixlore.dev>
References: <515101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515101#issuecomment-4718798111
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.21.0) 2.34.6`
 - nixpkgs: `/nix/store/kxf3k5sdq5cbs13sm9w109p5m9lyzh7x-source`
```

```
git show HEAD
commit a175c24b22a18fb3be8a0c8460c7f89a373772c5 (HEAD -> master, origin/master, origin/HEAD)
```

```
nix-build -A d2 --check
copying path '/nix/store/3haayk9sx1my4n21v7nfpp2g78cf8nbj-d2-0.7.1-go-modules' from 'https://cache.nixos.org'...
copying path '/nix/store/ch9rivgn5bj8kn7krkdk9j98lyh12cvs-install-shell-files' from 'https://cache.nixos.org'...
copying path '/nix/store/58wjx0lfw43z3m5six8lv63g6zgchwrh-source' from 'https://cache.nixos.org'...
copying path '/nix/store/dfdi6q2h9dz6qcz3s66l27lrgd7m1qfk-die-hook' from 'https://cache.flakehub.com'...
copying path '/nix/store/zn8gmbxxf5398hxg6y6nk5jimj85qj69-git-2.54.0-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/7ycp8j45iay38g9mjaxmy4jhwdsrb47y-go-1.26.3' from 'https://cache.nixos.org'...
copying path '/nix/store/a6r9ryv9pqcvwv8ffmzi4ichd5br0vl6-bzip2-1.0.8-bin' from 'https://cache.flakehub.com'...
copying path '/nix/store/3aikbnf5fq99gvw1wb242wrjnbj7fcr9-gnutar-1.35' from 'https://cache.flakehub.com'...
copying path '/nix/store/smy9r0qsipvnyidnpzfa12jkdrb92iys-gnu-config-2024-01-01' from 'https://cache.flakehub.com'...
copying path '/nix/store/clinbqq0dm364gzdglc78q7010lwmgzl-ed-1.22.5' from 'https://cache.flakehub.com'...
copying path '/nix/store/h7484di7imn15ihxmhzqrzbaszcaxyhw-xz-5.8.3-bin' from 'https://cache.flakehub.com'...
copying path '/nix/store/821i231dwfddarc4g270ka6pdscpqbng-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/araamnqpqfa6zp3lqsxvz3lwa6cmn2wl-update-autotools-gnu-config-scripts-hook' from 'https://cache.flakehub.com'...
copying path '/nix/store/zn3jzk0zwhml7pgx8slyiwmk5zv0ylmh-patch-2.8' from 'https://cache.flakehub.com'...
copying path '/nix/store/h7wdlg8glf70h0y97apnwblbvrc3cwhl-stdenv-darwin' from 'https://cache.flakehub.com'...
copying path '/nix/store/a14yxcqvv9x2l9mllgpirzhvz93pgprg-git-2.54.0' from 'https://cache.nixos.org'...
checking outputs of '/nix/store/6kgbb4gdgxn99kl9z1g7vs8rs1y5c5il-d2-0.7.1.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/58wjx0lfw43z3m5six8lv63g6zgchwrh-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: buildPhase
Building subPackage .
Building subPackage ./cmd/d2plugin-dagre
Building subPackage ./d2ast
Building subPackage ./d2chaos
Building subPackage ./d2cli
Building subPackage ./d2compiler
Building subPackage ./d2exporter
Building subPackage ./d2format
Building subPackage ./d2graph
Building subPackage ./d2ir
Building subPackage ./d2js
package oss.terrastruct.com/d2/d2js: build constraints exclude all Go files in /nix/var/nix/builds/nix-86808-3748172276/source/d2js
Building subPackage ./d2js/d2wasm
package oss.terrastruct.com/d2/d2js/d2wasm: build constraints exclude all Go files in /nix/var/nix/builds/nix-86808-3748172276/source/d2js/d2wasm
Building subPackage ./d2layouts
Building subPackage ./d2layouts/d2dagrelayout
Building subPackage ./d2layouts/d2elklayout
Building subPackage ./d2layouts/d2grid
Building subPackage ./d2layouts/d2layoutfeatures
Building subPackage ./d2layouts/d2near
Building subPackage ./d2layouts/d2sequence
Building subPackage ./d2lib
Building subPackage ./d2lsp
Building subPackage ./d2oracle
Building subPackage ./d2parser
Building subPackage ./d2plugin
Building subPackage ./d2renderers/d2animate
Building subPackage ./d2renderers/d2ascii
Building subPackage ./d2renderers/d2ascii/asciicanvas
Building subPackage ./d2renderers/d2ascii/asciiroute
Building subPackage ./d2renderers/d2ascii/asciishapes
Building subPackage ./d2renderers/d2ascii/charset
Building subPackage ./d2renderers/d2fonts
Building subPackage ./d2renderers/d2latex
Building subPackage ./d2renderers/d2sketch
Building subPackage ./d2renderers/d2svg
Building subPackage ./d2renderers/d2svg/appendix
Building subPackage ./d2renderers/d2svg/dark_theme
oss.terrastruct.com/d2/d2renderers/d2svg/dark_theme: no non-test Go files in /nix/var/nix/builds/nix-86808-3748172276/source/d2renderers/d2svg/dark_theme
Building subPackage ./d2target
Building subPackage ./d2themes
Building subPackage ./d2themes/d2themescatalog
Building subPackage ./lib/background
Building subPackage ./lib/color
Building subPackage ./lib/compression
Building subPackage ./lib/env
Building subPackage ./lib/font
Building subPackage ./lib/geo
Building subPackage ./lib/imgbundler
Building subPackage ./lib/jsrunner
Building subPackage ./lib/label
Building subPackage ./lib/log
Building subPackage ./lib/memfs
Building subPackage ./lib/pdf
Building subPackage ./lib/png
Building subPackage ./lib/pptx
Building subPackage ./lib/shape
Building subPackage ./lib/simplelog
Building subPackage ./lib/svg
Building subPackage ./lib/syncmap
Building subPackage ./lib/textmeasure
Building subPackage ./lib/time
Building subPackage ./lib/urlenc
Building subPackage ./lib/version
Building subPackage ./lib/xgif
buildPhase completed in 30 seconds
Running phase: checkPhase
ok      oss.terrastruct.com/d2/d2ast    0.937s
ok      oss.terrastruct.com/d2/d2chaos  0.669s
ok      oss.terrastruct.com/d2/d2cli    0.665s
ok      oss.terrastruct.com/d2/d2compiler       1.579s
ok      oss.terrastruct.com/d2/d2exporter       0.960s
ok      oss.terrastruct.com/d2/d2format 0.401s
ok      oss.terrastruct.com/d2/d2graph  0.666s
ok      oss.terrastruct.com/d2/d2ir     0.867s
ok      oss.terrastruct.com/d2/d2layouts/d2grid 0.541s
ok      oss.terrastruct.com/d2/d2layouts/d2sequence     0.767s
ok      oss.terrastruct.com/d2/d2lsp    0.502s
ok      oss.terrastruct.com/d2/d2oracle 1.485s
ok      oss.terrastruct.com/d2/d2parser 0.846s
ok      oss.terrastruct.com/d2/d2renderers/d2fonts      0.475s
ok      oss.terrastruct.com/d2/d2renderers/d2latex      0.734s
ok      oss.terrastruct.com/d2/d2renderers/d2sketch     1.783s
ok      oss.terrastruct.com/d2/d2renderers/d2svg        0.605s
ok      oss.terrastruct.com/d2/d2renderers/d2svg/appendix       0.968s
ok      oss.terrastruct.com/d2/d2renderers/d2svg/dark_theme     1.139s
ok      oss.terrastruct.com/d2/lib/geo  0.425s
ok      oss.terrastruct.com/d2/lib/imgbundler   0.657s
ok      oss.terrastruct.com/d2/lib/textmeasure  0.559s
ok      oss.terrastruct.com/d2/lib/urlenc       0.417s
ok      oss.terrastruct.com/d2/lib/xgif 3.549s
checkPhase completed in 40 seconds
Running phase: installPhase
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-86808-3748172276/ in /nix/store/qr9wqdv0r4b32gd9c7xhfxy3c9zjl0b2-d2-0.7.1...
gzipping man pages under /nix/store/qr9wqdv0r4b32gd9c7xhfxy3c9zjl0b2-d2-0.7.1/share/man/
patching script interpreter paths in /nix/store/qr9wqdv0r4b32gd9c7xhfxy3c9zjl0b2-d2-0.7.1
stripping (with command strip and flags -S) in  /nix/store/qr9wqdv0r4b32gd9c7xhfxy3c9zjl0b2-d2-0.7.1/bin
/nix/store/lgrqbq1vqj0vjahy1h2fwxmxv8qv5nia-d2-0.7.1
```

As far as I can tell `libgbm` should not get pulled in for building d2 on darwin because `libdrm` does not have it as a supported platform. Any chance your `d2/package.nix` is edited or something?
