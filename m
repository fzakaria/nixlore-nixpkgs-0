From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dart: 3.9.4 -> 3.10.4
Date: Tue, 16 Dec 2025 22:44:35 +0000
Message-ID: <462771.c3662749400@nixpkgs.nixlore.dev>
In-Reply-To: <462771@nixpkgs.nixlore.dev>
References: <462771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462771#issuecomment-3662749400
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462771`
Commit: `b9ed7e8071c1732dbe3f62479ee734ec25620dc6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- bitwarden-desktop

  :white_check_mark: 46 packages built:

- adw-gtk3
- ags
- cosmic-settings-daemon
- dart
- dart-sass
- dart-sass.pubcache
- discourse
- discourseAllPlugins
- domine
- domine.pubcache
- feishin
- flutterPackages-source.v3_32
- flutterPackages-source.v3_35
- fvm
- fvm.pubcache
- gitlab
- gitlab-ee
- homer
- hyprpanel
- jekyll
- jsonnet
- jsonnet.doc
- mealie
- mealie.dist
- melos
- melos.pubcache
- protoc-gen-dart
- protoc-gen-dart.pubcache
- quarto
- quartoMinimal
- r2modman
- redisinsight
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- rustdesk-flutter
- rustdesk-flutter.debug
- rustdesk-flutter.pubcache
- shopware-cli
- tuliprox
- unsure
- unsure.pubcache
- voicevox
- vscode-runner
- vscode-runner.pubcache

---
### `aarch64-linux`

  :x: 1 package failed to build:

- bitwarden-desktop

  :white_check_mark: 46 packages built:

- adw-gtk3
- ags
- cosmic-settings-daemon
- dart
- dart-sass
- dart-sass.pubcache
- discourse
- discourseAllPlugins
- domine
- domine.pubcache
- feishin
- flutterPackages-source.v3_32
- flutterPackages-source.v3_35
- fvm
- fvm.pubcache
- gitlab
- gitlab-ee
- homer
- hyprpanel
- jekyll
- jsonnet
- jsonnet.doc
- mealie
- mealie.dist
- melos
- melos.pubcache
- protoc-gen-dart
- protoc-gen-dart.pubcache
- quarto
- quartoMinimal
- r2modman
- redisinsight
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- rustdesk-flutter
- rustdesk-flutter.debug
- rustdesk-flutter.pubcache
- shopware-cli
- tuliprox
- unsure
- unsure.pubcache
- voicevox
- vscode-runner
- vscode-runner.pubcache

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- rstudio
- rstudioWrapper

  :white_check_mark: 28 packages built:

- adw-gtk3
- bitwarden-desktop
- dart
- dart-sass
- dart-sass.pubcache
- domine
- domine.pubcache
- feishin
- fvm
- fvm.pubcache
- homer
- jekyll
- jsonnet
- jsonnet.doc
- mealie
- mealie.dist
- melos
- melos.pubcache
- protoc-gen-dart
- protoc-gen-dart.pubcache
- quarto
- quartoMinimal
- r2modman
- shopware-cli
- tuliprox
- unsure
- unsure.pubcache
- voicevox

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- rstudio
- rstudioWrapper

  :white_check_mark: 28 packages built:

- adw-gtk3
- bitwarden-desktop
- dart
- dart-sass
- dart-sass.pubcache
- domine
- domine.pubcache
- feishin
- fvm
- fvm.pubcache
- homer
- jekyll
- jsonnet
- jsonnet.doc
- mealie
- mealie.dist
- melos
- melos.pubcache
- protoc-gen-dart
- protoc-gen-dart.pubcache
- quarto
- quartoMinimal
- r2modman
- shopware-cli
- tuliprox
- unsure
- unsure.pubcache
- voicevox

---

Error logs: `x86_64-linux`

bitwarden-desktop
<pre>[Main]       ./src/key-management/biometrics/os-biometrics-linux.service.ts 9.72 KiB [built] [code generated]
[Main]   + 20 modules
[Main]   main (webpack 5.103.0) compiled successfully in 19501 ms
[Main] npm run build:main exited with code 0
npm error Lifecycle script `build` failed with error:
npm error code 1
npm error path /build/source/apps/desktop
npm error workspace @bitwarden/desktop@2025.12.0
npm error location /build/source/apps/desktop
npm error command failed
npm error command sh -c concurrently -n Main,Rend,Prel -c yellow,cyan &quot;npm run build:main&quot; &quot;npm run build:renderer&quot; &quot;npm run build:preload&quot;

ERROR: `npm build` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (build) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to &quot;error:0308010C:digital envelope routines::unsupported&quot;, add `NODE_OPTIONS = &quot;--openssl-legacy-provider&quot;` to your derivation
  See https://redirect.github.com/webpack/webpack/issues/14532 for more information.
</pre>

---

Error logs: `aarch64-linux`

bitwarden-desktop
<pre>[Main]       ./src/key-management/biometrics/os-biometrics-linux.service.ts 9.72 KiB [built] [code generated]
[Main]   + 20 modules
[Main]   main (webpack 5.103.0) compiled successfully in 37634 ms
[Main] npm run build:main exited with code 0
npm error Lifecycle script `build` failed with error:
npm error code 1
npm error path /build/source/apps/desktop
npm error workspace @bitwarden/desktop@2025.12.0
npm error location /build/source/apps/desktop
npm error command failed
npm error command sh -c concurrently -n Main,Rend,Prel -c yellow,cyan &quot;npm run build:main&quot; &quot;npm run build:renderer&quot; &quot;npm run build:preload&quot;

ERROR: `npm build` failed

Here are a few things you can try, depending on the error:
1. Make sure your build script (build) exists
  If there is none, set `dontNpmBuild = true`.
2. If the error being thrown is something similar to &quot;error:0308010C:digital envelope routines::unsupported&quot;, add `NODE_OPTIONS = &quot;--openssl-legacy-provider&quot;` to your derivation
  See https://redirect.github.com/webpack/webpack/issues/14532 for more information.
</pre>
