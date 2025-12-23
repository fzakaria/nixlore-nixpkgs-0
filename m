From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-shelly-exporter: 1.0.0 -> 0-unstable-2025-03-19
Date: Tue, 23 Dec 2025 00:32:37 +0000
Message-ID: <473086.c3684641327@nixpkgs.nixlore.dev>
In-Reply-To: <473086@nixpkgs.nixlore.dev>
References: <473086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473086#issuecomment-3684641327
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #473086
- Attribute: `prometheus-shelly-exporter`
- System: `x86_64-linux`

### Step 1: Build Source (`.src`)

- **Command**: `nix build --print-build-logs --no-link --substituters '' --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).prometheus-shelly-exporter.src'`
- **Status**: Exit Code: 0

Source Build Logs
```
this derivation will be built:
  /nix/store/zjvymq4rl8dmk5fgqmxd8l1w0cg7n5zv-source.drv
building '/nix/store/zjvymq4rl8dmk5fgqmxd8l1w0cg7n5zv-source.drv'...
source> structuredAttrs is enabled
source> 
source> trying https://github.com/aexel90/shelly_exporter/archive/2e82fb01ec9337f6e2c68267e6d43c0f1677c481.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source>   0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
source> 100 545964   0 545964   0     0 914848     0  --:--:-- --:--:-- --:--:-- 118.2M
source> unpacking source archive /build/download.tar.gz

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /home/jrestivo/dev/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).prometheus-shelly-exporter'`
- **Status**: Exit Code: 0

Package Build Logs
```
this derivation will be built:
  /nix/store/js9894djqykxf9q07v2k4i10amd59n8b-shelly_exporter-0-unstable-2025-03-19.drv
building '/nix/store/js9894djqykxf9q07v2k4i10amd59n8b-shelly_exporter-0-unstable-2025-03-19.drv'...
shelly_exporter> Running phase: unpackPhase
shelly_exporter> unpacking source archive /nix/store/a57hm7ksnhi9ngp0w82wfs56bxrgizx3-source
shelly_exporter> source root is source
shelly_exporter> Running phase: patchPhase
shelly_exporter> Running phase: updateAutotoolsGnuConfigScriptsPhase
shelly_exporter> Running phase: configurePhase
shelly_exporter> Running phase: buildPhase
shelly_exporter> Building subPackage .
shelly_exporter> Building subPackage ./collector
shelly_exporter> Building subPackage ./metric
shelly_exporter> Building subPackage ./shelly
shelly_exporter> Running phase: checkPhase
shelly_exporter> Running phase: installPhase
shelly_exporter> Running phase: fixupPhase
shelly_exporter> shrinking RPATHs of ELF executables and libraries in /nix/store/kc8dwh1c8yr5bv4wj49986gram1l3h97-shelly_exporter-0-unstable-2025-03-19
shelly_exporter> shrinking /nix/store/kc8dwh1c8yr5bv4wj49986gram1l3h97-shelly_exporter-0-unstable-2025-03-19/bin/shelly_exporter
shelly_exporter> checking for references to /build/ in /nix/store/kc8dwh1c8yr5bv4wj49986gram1l3h97-shelly_exporter-0-unstable-2025-03-19...
shelly_exporter> patching script interpreter paths in /nix/store/kc8dwh1c8yr5bv4wj49986gram1l3h97-shelly_exporter-0-unstable-2025-03-19
shelly_exporter> stripping (with command strip and flags -S -p) in  /nix/store/kc8dwh1c8yr5bv4wj49986gram1l3h97-shelly_exporter-0-unstable-2025-03-19/bin

```
