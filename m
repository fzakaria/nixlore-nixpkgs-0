From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sc2-smurf-detector: add package
Date: Thu, 01 Jan 2026 00:24:49 +0000
Message-ID: <475627.c3703096617@nixpkgs.nixlore.dev>
In-Reply-To: <475627@nixpkgs.nixlore.dev>
References: <475627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475627#issuecomment-3703096617
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #475627
- Attribute: `sc2-smurf-detector`
- System: `x86_64-linux`

### Step 1: Build `.src`

- **Command**: `nix-build --no-out-link --substituters '' --expr 'with import /tmp/nix-shell.nWtaWw/.tmpzLggWg/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; sc2-smurf-detector.src'`
- **Status**: Exit Code: 0

src Build Logs
```
this derivation will be built:
  /nix/store/mrfshz4qfxg7g5ck24y8hli43qxq4r71-source.drv
building '/nix/store/mrfshz4qfxg7g5ck24y8hli43qxq4r71-source.drv'...
structuredAttrs is enabled

trying https://git.kittycloud.eu/mizule/sc2-smurf-detector/archive/v0.1.2.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 25857 100 25857   0     0 24663     0   0:00:01  0:00:01 --:--:-- 24672
unpacking source archive /build/download.tar.gz
/nix/store/81j298nd0rs3hb4mp7d36y5cfkjy4rhd-source

```
### Step 2: Build `.cargoDeps`

- **Command**: `nix-build --no-out-link --substituters '' --expr 'with import /tmp/nix-shell.nWtaWw/.tmpzLggWg/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; sc2-smurf-detector.cargoDeps'`
- **Status**: Exit Code: 0

cargoDeps Build Logs (Last 100 lines)
```
...
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/tauri-winrt-notification-0.7.2
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/tempfile-3.24.0
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/thiserror-2.0.17
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/thiserror-impl-2.0.17
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/time-0.3.44
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/time-core-0.1.6
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/tinystr-0.8.2
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/tokio-1.48.0
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/tokio-native-tls-0.3.1
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/tokio-rustls-0.26.4
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/tokio-util-0.7.17
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/toml-0.9.10+spec-1.1.0
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/toml_datetime-0.7.5+spec-1.1.0
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/toml_edit-0.23.10+spec-1.0.0
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/toml_parser-1.0.6+spec-1.1.0
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/toml_writer-1.0.6+spec-1.1.0
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/tower-0.5.2
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/tower-http-0.6.8
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/tower-layer-0.3.3
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/tower-service-0.3.3
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/tracing-0.1.44
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/tracing-attributes-0.1.31
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/tracing-core-0.1.36
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/try-lock-0.2.5
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/uds_windows-1.1.0
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/unicode-ident-1.0.22
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/untrusted-0.9.0
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/url-2.5.7
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/utf8_iter-1.0.4
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/utf8parse-0.2.2
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/uuid-1.19.0
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/vcpkg-0.2.15
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/want-0.3.1
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/wasi-0.11.1+wasi-snapshot-preview1
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/wasip2-1.0.1+wasi-0.2.4
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/wasm-bindgen-0.2.106
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/wasm-bindgen-futures-0.4.56
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/wasm-bindgen-macro-0.2.106
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/wasm-bindgen-macro-support-0.2.106
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/wasm-bindgen-shared-0.2.106
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/web-sys-0.3.83
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/winapi-0.3.9
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/winapi-i686-pc-windows-gnu-0.4.0
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/winapi-x86_64-pc-windows-gnu-0.4.0
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows-0.61.3
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows-collections-0.2.0
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows-core-0.61.2
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows-future-0.2.1
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows-implement-0.60.2
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows-interface-0.59.3
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows-link-0.1.3
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows-link-0.2.1
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows-numerics-0.2.0
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows-registry-0.6.1
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows-result-0.3.4
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows-result-0.4.1
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows-strings-0.4.2
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows-strings-0.5.1
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows-sys-0.52.0
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows-sys-0.60.2
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows-sys-0.61.2
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows-targets-0.52.6
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows-targets-0.53.5
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows-threading-0.1.0
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows-version-0.1.7
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows_aarch64_gnullvm-0.52.6
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows_aarch64_gnullvm-0.53.1
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows_aarch64_msvc-0.52.6
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows_aarch64_msvc-0.53.1
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows_i686_gnu-0.52.6
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows_i686_gnu-0.53.1
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows_i686_gnullvm-0.52.6
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows_i686_gnullvm-0.53.1
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows_i686_msvc-0.52.6
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows_i686_msvc-0.53.1
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows_x86_64_gnu-0.52.6
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows_x86_64_gnu-0.53.1
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows_x86_64_gnullvm-0.52.6
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows_x86_64_gnullvm-0.53.1
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows_x86_64_msvc-0.52.6
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/windows_x86_64_msvc-0.53.1
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/winnow-0.7.14
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/wit-bindgen-0.46.0
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/writeable-0.6.2
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/yoke-0.8.1
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/yoke-derive-0.8.1
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/zbus-5.12.0
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/zbus_macros-5.12.0
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/zbus_names-4.2.0
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/zerofrom-0.1.6
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/zerofrom-derive-0.1.6
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/zeroize-1.8.2
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/zerotrie-0.2.3
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/zerovec-0.11.5
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/zerovec-derive-0.11.2
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/zmij-1.0.2
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/zvariant-5.8.0
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/zvariant_derive-5.8.0
Unpacking to /nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor/zvariant_utils-3.2.1
/nix/store/sgn4kp1bx9v8amyp3scgabjcj66h79sx-sc2-smurf-detector-0.1.2-vendor
```
### Step 3: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /tmp/nix-shell.nWtaWw/.tmpzLggWg/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).sc2-smurf-detector'`
- **Status**: Exit Code: 0

Package Build Logs (Last 100 lines)
```
...
sc2-smurf-detector>    Compiling yoke-derive v0.8.1
sc2-smurf-detector>    Compiling zerovec-derive v0.11.2
sc2-smurf-detector>    Compiling displaydoc v0.2.5
sc2-smurf-detector>    Compiling enumflags2_derive v0.7.12
sc2-smurf-detector>    Compiling tracing-attributes v0.1.31
sc2-smurf-detector>    Compiling openssl-macros v0.1.1
sc2-smurf-detector>    Compiling async-trait v0.1.89
sc2-smurf-detector>    Compiling serde_repr v0.1.20
sc2-smurf-detector>    Compiling clap_derive v4.5.49
sc2-smurf-detector>    Compiling polling v3.11.0
sc2-smurf-detector>    Compiling zerofrom v0.1.6
sc2-smurf-detector>    Compiling tracing v0.1.44
sc2-smurf-detector>    Compiling tokio-util v0.7.17
sc2-smurf-detector>    Compiling yoke v0.8.1
sc2-smurf-detector>    Compiling tower v0.5.2
sc2-smurf-detector>    Compiling zerovec v0.11.5
sc2-smurf-detector>    Compiling zerotrie v0.2.3
sc2-smurf-detector>    Compiling h2 v0.4.12
sc2-smurf-detector>    Compiling async-signal v0.2.13
sc2-smurf-detector>    Compiling tinystr v0.8.2
sc2-smurf-detector>    Compiling potential_utf v0.1.4
sc2-smurf-detector>    Compiling async-process v2.5.0
sc2-smurf-detector>    Compiling tower-http v0.6.8
sc2-smurf-detector>    Compiling icu_locale_core v2.1.1
sc2-smurf-detector>    Compiling icu_collections v2.1.1
sc2-smurf-detector>    Compiling clap v4.5.53
sc2-smurf-detector>    Compiling icu_provider v2.1.1
sc2-smurf-detector>    Compiling icu_normalizer v2.1.1
sc2-smurf-detector>    Compiling icu_properties v2.1.2
sc2-smurf-detector>    Compiling zvariant_utils v3.2.1
sc2-smurf-detector>    Compiling enumflags2 v0.7.12
sc2-smurf-detector>    Compiling serde_urlencoded v0.7.1
sc2-smurf-detector>    Compiling tokio-native-tls v0.3.1
sc2-smurf-detector>    Compiling zvariant_derive v5.8.0
sc2-smurf-detector>    Compiling idna_adapter v1.2.1
sc2-smurf-detector>    Compiling idna v1.1.0
sc2-smurf-detector>    Compiling hyper v1.8.1
sc2-smurf-detector>    Compiling zvariant v5.8.0
sc2-smurf-detector>    Compiling url v2.5.7
sc2-smurf-detector>    Compiling hyper-util v0.1.19
sc2-smurf-detector>    Compiling zbus_names v4.2.0
sc2-smurf-detector>    Compiling hyper-tls v0.6.0
sc2-smurf-detector>    Compiling reqwest v0.12.28
sc2-smurf-detector>    Compiling zbus_macros v5.12.0
sc2-smurf-detector>    Compiling zbus v5.12.0
sc2-smurf-detector>    Compiling notify-rust v4.11.7
sc2-smurf-detector>    Compiling sc2-smurf-detector v0.1.2 (/build/source)
sc2-smurf-detector>     Finished `release` profile [optimized] target(s) in 29.95s
sc2-smurf-detector> Executing cargoInstallPostBuildHook
sc2-smurf-detector> Finished cargoInstallPostBuildHook
sc2-smurf-detector> Finished cargoBuildHook
sc2-smurf-detector> buildPhase completed in 31 seconds
sc2-smurf-detector> Running phase: checkPhase
sc2-smurf-detector> Executing cargoCheckHook
sc2-smurf-detector> cargoCheckHook flags: -j 24 --profile release --target x86_64-unknown-linux-gnu --offline --
sc2-smurf-detector>    Compiling sc2-smurf-detector v0.1.2 (/build/source)
sc2-smurf-detector>     Finished `release` profile [optimized] target(s) in 0.91s
sc2-smurf-detector>      Running unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/deps/sc2_smurf_detector-a9342d5faaa08db1)
sc2-smurf-detector> 
sc2-smurf-detector> running 0 tests
sc2-smurf-detector> 
sc2-smurf-detector> test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
sc2-smurf-detector> 
sc2-smurf-detector>      Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/sc2_smurf_detector-3cf093da93c5e30d)
sc2-smurf-detector> 
sc2-smurf-detector> running 0 tests
sc2-smurf-detector> 
sc2-smurf-detector> test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
sc2-smurf-detector> 
sc2-smurf-detector>      Running tests/logic_tests.rs (target/x86_64-unknown-linux-gnu/release/deps/logic_tests-bfaa42b180db8da5)
sc2-smurf-detector> 
sc2-smurf-detector> running 9 tests
sc2-smurf-detector> test test_boundary_condition_exactly_ten_percent ... ok
sc2-smurf-detector> test test_empty_match_history ... ok
sc2-smurf-detector> test test_fails_gracefully_if_solo ... ok
sc2-smurf-detector> test test_handles_missing_duration_safely ... ok
sc2-smurf-detector> test test_identifies_opponent_correctly ... ok
sc2-smurf-detector> test test_identifies_opponent_regardless_of_order ... ok
sc2-smurf-detector> test test_legit_player_is_safe ... ok
sc2-smurf-detector> test test_short_wins_do_not_count_as_smurfing ... ok
sc2-smurf-detector> test test_smurf_detection ... ok
sc2-smurf-detector> 
sc2-smurf-detector> test result: ok. 9 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
sc2-smurf-detector> 
sc2-smurf-detector>    Doc-tests sc2_smurf_detector
sc2-smurf-detector> 
sc2-smurf-detector> running 0 tests
sc2-smurf-detector> 
sc2-smurf-detector> test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s
sc2-smurf-detector> 
sc2-smurf-detector> Finished cargoCheckHook
sc2-smurf-detector> Running phase: installPhase
sc2-smurf-detector> Executing cargoInstallHook
sc2-smurf-detector> Finished cargoInstallHook
sc2-smurf-detector> Running phase: fixupPhase
sc2-smurf-detector> shrinking RPATHs of ELF executables and libraries in /nix/store/lszr2k621k6kma3xq38rin84362pddyj-sc2-smurf-detector-0.1.2
sc2-smurf-detector> shrinking /nix/store/lszr2k621k6kma3xq38rin84362pddyj-sc2-smurf-detector-0.1.2/bin/sc2-smurf-detector
sc2-smurf-detector> checking for references to /build/ in /nix/store/lszr2k621k6kma3xq38rin84362pddyj-sc2-smurf-detector-0.1.2...
sc2-smurf-detector> patching script interpreter paths in /nix/store/lszr2k621k6kma3xq38rin84362pddyj-sc2-smurf-detector-0.1.2
sc2-smurf-detector> stripping (with command strip and flags -S -p) in  /nix/store/lszr2k621k6kma3xq38rin84362pddyj-sc2-smurf-detector-0.1.2/bin
```
