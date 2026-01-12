From: "mayersj1" <mayersj1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jj-fzf
Date: Mon, 12 Jan 2026 21:26:26 +0000
Message-ID: <479498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479498
X-GitHub-Login: mayersj1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Attempt to install jj-fzf

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318794295/nixlog/1

### Relevant log output

```console
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
install flags: SHELL=/nix/store/yi3x6xpilh0bq0bgb61imy6gpv8b1la4-bash-5.3p3/bin/bash PREFIX=/nix/store/ah2wc4lq83m97g924mk6z119924vl8zg-jj-fzf-0.34.0 install
  GEN      check-deps
  OK         All preflight.sh checks passed
  GEN      doc/jj-fzf.1
doc/jj-fzf+cmds.1.md-301-  |
doc/jj-fzf+cmds.1.md-302-  = Function `format_short_change_id_with_hidden_and_divergent_info` doesn't exist
doc/jj-fzf+cmds.1.md-303-Hint: Did you mean `format_short_change_id`, `format_short_change_id_with_change_offset`, `format_short_commit_header`, `format_s
hort_commit_header_redacted`, `format_short_commit_id`, `format_short_id`, `format_short_signature`, `format_short_signature_oneline`?
doc/jj-fzf+cmds.1.md:304:__CMDRR_ERROR__=1
make: *** [Makefile.mk:45: doc/jj-fzf.1] Error 1
```

### Additional context

While the hydra build above points to a linux build, the same error occurs on aarch64-darwin

### System metadata

 nix-shell -p nix-info --run "nix-info -m"
unpacking 'https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/%2A.tar.gz' into the Git cache...
this path will be fetched (1.7 KiB download, 4.3 KiB unpacked):
  /nix/store/315wff18i97ykqgpd4fbx28d8vkh00g7-nix-info
copying path '/nix/store/315wff18i97ykqgpd4fbx28d8vkh00g7-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.15.1) 2.33.0`
 - channels(root): `""`
 - nixpkgs: `/nix/store/a47in4d39ig0vxdv8p3lsxbllpl1vvny-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479498
