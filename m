From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: firefox-devedition-unwrapped
Date: Mon, 13 Jul 2026 18:25:37 +0000
Message-ID: <541558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541558
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

build firefox-devedition on either `x86_64-linux` or `aarch64-linux`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/337382160

### Relevant log output

```console
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: Inherited flag "-fembed-bitcode=all" is not supported by the currently used CC
warning: swgl@0.1.0: clang++: warning: overriding '-ffast-math' option with '-ffp-contract=off' [-Woverriding-option]
   Compiling gkrust-uniffi-components v0.1.0 (/build/firefox-152.0/toolkit/components/uniffi-bindgen-gecko-js/components)
   Compiling wr_glyph_rasterizer v0.1.0 (/build/firefox-152.0/gfx/wr/wr_glyph_rasterizer)
   Compiling jog v0.1.0 (/build/firefox-152.0/toolkit/components/glean/bindings/jog)
   Compiling happy_eyeballs_glue v0.1.0 (/build/firefox-152.0/netwerk/protocol/http/happy_eyeballs_glue)
   Compiling fog_control v0.1.0 (/build/firefox-152.0/toolkit/components/glean)
   Compiling wgpu_bindings v0.1.0 (/build/firefox-152.0/gfx/wgpu_bindings)
   Compiling gecko-trace v0.1.0 (/build/firefox-152.0/toolkit/components/gecko-trace)
   Compiling neqo_glue v0.1.0 (/build/firefox-152.0/netwerk/socket/neqo_glue)
   Compiling data_storage v0.0.1 (/build/firefox-152.0/security/manager/ssl/data_storage)
   Compiling webrender_bindings v0.1.0 (/build/firefox-152.0/gfx/webrender_bindings)
   Compiling gkrust-shared v0.1.0 (/build/firefox-152.0/toolkit/library/rust/shared)
   Compiling gkrust v0.1.0 (/build/firefox-152.0/toolkit/library/rust)
    Finished `release` profile [optimized] target(s) in 21m 41s
toolkit/library/rust/libgkrust.a
:
make[3]: Leaving directory '/build/firefox-152.0/objdir/toolkit/library/rust'
make[2]: Leaving directory '/build/firefox-152.0/objdir'
make[1]: *** [/build/firefox-152.0/config/recurse.mk:34: compile] Error 2
make[1]: Leaving directory '/build/firefox-152.0/objdir'
make: *** [/build/firefox-152.0/config/rules.mk:357: default] Error 2
```

### Additional context

didn't actually try building up until that point on my system, it just started compiling and I looked into it

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/wgvvbx14rkkisi3r2zbgfh50c263wii4-source`

### Notify maintainers

@jopejoe1 
@rhendric 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/541558
