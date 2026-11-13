From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: obs-studio-plugins.obs-advanced-masks
Date: Fri, 13 Nov 2026 05:58:07 +0000
Message-ID: <587525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/587525
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1) Run `nix build github:NixOS/nixpkgs/d4f25a3#obs-studio-plugins.obs-advanced-masks -vLj64`
2) Observe build failure

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/352626379

### Relevant log output

```console
obs-advanced-masks> [ 88%] Building C object CMakeFiles/obs-advanced-masks.dir/src/obs-utils.c.o
obs-advanced-masks> [ 88%] Building C object CMakeFiles/obs-advanced-masks.dir/src/mask-shape.c.o
obs-advanced-masks> /build/source/src/obs-utils.c: In function 'load_shader_from_file':
obs-advanced-masks> /build/source/src/obs-utils.c:111:37: error: initialization discards 'const' qualifier from pointer target type [-Werror=discarded-qualifiers]
obs-advanced-masks>   111 |                         char *pos = strrchr(file_name, '/');
obs-advanced-masks>       |                                     ^~~~~~~
obs-advanced-masks> At top level:
obs-advanced-masks> cc1: note: unrecognized command-line option '-Wno-unused-command-line-argument' may have been intended to silence earlier diagnostics
obs-advanced-masks> cc1: all warnings being treated as errors
obs-advanced-masks> make[2]: *** [CMakeFiles/obs-advanced-masks.dir/build.make:177: CMakeFiles/obs-advanced-masks.dir/src/obs-utils.c.o] Error 1
obs-advanced-masks> make[2]: *** Waiting for unfinished jobs....
obs-advanced-masks> make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/obs-advanced-masks.dir/all] Error 2
obs-advanced-masks> make: *** [Makefile:156: all] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.6, NixOS, 26.11 (Zokor), 26.11.20260919.20b1ddd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/hqplg5bh73ijq5g6xpwsxsgvz4fj6v2r-source`

### Notify maintainers

@rytswd 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/587525
