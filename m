From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig_0_17: 0.17.0 -> 0.17.1
Date: Wed, 04 Nov 2026 22:53:56 +0000
Message-ID: <582554.c6644234149@nixpkgs.nixlore.dev>
In-Reply-To: <582554@nixpkgs.nixlore.dev>
References: <582554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582554#issuecomment-6644234149
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582554`
Commit: `3307dce273ebe6c97eb7e783770583eb3603141b`

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- river-channel
- rhine

  ✅ 15 packages built:

- anyzig
- zig (zig_0_17)
- zigscient
- zls (zls_0_17)
- zigStdenv
- cargo-zigbuild
- ly
- cargo-lambda
- kiesel
- pkgsZig.stdenv
- rad-key
- ocamlPackages.eris (ocamlPackages_latest.eris)
- ghostty
- ocamlPackages.kapla (ocamlPackages_latest.kapla)
- owi

---

river-channel
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
zig build flags: -j128 -Dcpu=baseline --release=safe
info(verbose): /nix/store/nkl5z37clgi8wag15pykv0xqmmyacsli-zig-0.17.1/bin/zig build-exe --cache-dir .zig-cache --global-cache-dir /build/.zig-global-cache --build-root . --zig-lib-dir /nix/store/nkl5z37clgi8wag15pykv0xqmmyacsli-zig-0.17.1/lib/zig --name configurer -fsingle-threaded --dep @build --dep @dependencies -Mroot=/nix/store/nkl5z37clgi8wag15pykv0xqmmyacsli-zig-0.17.1/lib/zig/compiler/configurer.zig -Mtributary-0.4.1-tqCfW5jFAAASNG4kHOmwHkahf3XM4m2FEU1qeRB8CvCZ=zig-pkg/tributary-0.4.1-tqCfW5jFAAASNG4kHOmwHkahf3XM4m2FEU1qeRB8CvCZ/build.zig -Mwayland-0.6.0-lQa1kqz8AQADQmdNJsNhLoNHcnEGEUjrOaPV-dtEnEmX=zig-pkg/wayland-0.6.0-lQa1kqz8AQADQmdNJsNhLoNHcnEGEUjrOaPV-dtEnEmX/build.zig --dep tributary-0.4.1-tqCfW5jFAAASNG4kHOmwHkahf3XM4m2FEU1qeRB8CvCZ --dep wayland-0.6.0-lQa1kqz8AQADQmdNJsNhLoNHcnEGEUjrOaPV-dtEnEmX -M@dependencies=.zig-cache/o/56e7e070dc6ad2b891da81dde5f116f7/dependencies.zig --dep wayland=wayland-0.6.0-lQa1kqz8AQADQmdNJsNhLoNHcnEGEUjrOaPV-dtEnEmX --dep tributary=tributary-0.4.1-tqCfW5jFAAASNG4kHOmwHkahf3XM4m2FEU1qeRB8CvCZ -M@build=build.zig --listen=-
build.zig:88:11: error: no field named &#x27;args&#x27; in struct &#x27;Build&#x27;
    if (b.args) |args| {
          ^~~~
/nix/store/nkl5z37clgi8wag15pykv0xqmmyacsli-zig-0.17.1/lib/zig/std/Build.zig:1:1: note: struct declared here
const Build = @This();
^~~~~
referenced by:
    runPackageScript [inlined]: /nix/store/nkl5z37clgi8wag15pykv0xqmmyacsli-zig-0.17.1/lib/zig/std/Build.zig:2156:50
    main: /nix/store/nkl5z37clgi8wag15pykv0xqmmyacsli-zig-0.17.1/lib/zig/compiler/configurer.zig:138:29
    4 reference(s) hidden; use &#x27;-freference-trace=6&#x27; to see all references
error: command reported 1 compilation errors: /nix/store/nkl5z37clgi8wag15pykv0xqmmyacsli-zig-0.17.1/bin/zig build-exe --cache-dir .zig-cache --global-cache-dir /build/.zig-global-cache --build-root . --zig-lib-dir /nix/store/nkl5z37clgi8wag15pykv0xqmmyacsli-zig-0.17.1/lib/zig --name configurer -fsingle-threaded --dep @build --dep @dependencies -Mroot=/nix/store/nkl5z37clgi8wag15pykv0xqmmyacsli-zig-0.17.1/lib/zig/compiler/configurer.zig -Mtributary-0.4.1-tqCfW5jFAAASNG4kHOmwHkahf3XM4m2FEU1qeRB8CvCZ=zig-pkg/tributary-0.4.1-tqCfW5jFAAASNG4kHOmwHkahf3XM4m2FEU1qeRB8CvCZ/build.zig -Mwayland-0.6.0-lQa1kqz8AQADQmdNJsNhLoNHcnEGEUjrOaPV-dtEnEmX=zig-pkg/wayland-0.6.0-lQa1kqz8AQADQmdNJsNhLoNHcnEGEUjrOaPV-dtEnEmX/build.zig --dep tributary-0.4.1-tqCfW5jFAAASNG4kHOmwHkahf3XM4m2FEU1qeRB8CvCZ --dep wayland-0.6.0-lQa1kqz8AQADQmdNJsNhLoNHcnEGEUjrOaPV-dtEnEmX -M@dependencies=.zig-cache/o/56e7e070dc6ad2b891da81dde5f116f7/dependencies.zig --dep wayland=wayland-0.6.0-lQa1kqz8AQADQmdNJsNhLoNHcnEGEUjrOaPV-dtEnEmX --dep tributary=tributary-0.4.1-tqCfW5jFAAASNG4kHOmwHkahf3XM4m2FEU1qeRB8CvCZ -M@build=build.zig --listen=-</pre>
