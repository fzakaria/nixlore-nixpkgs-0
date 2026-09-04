From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] installAgentSkills: init hook and convert various
Date: Fri, 04 Sep 2026 15:14:51 +0000
Message-ID: <558216.c5542552988@nixpkgs.nixlore.dev>
In-Reply-To: <558216@nixpkgs.nixlore.dev>
References: <558216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558216#issuecomment-5542552988
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 558216 --additional-package installAgentSkills.tests`
Commit: `59369f752ceaaaece2acdd30f2d1a1160479c69e`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- herdr

  :white_check_mark: 11 packages built:

- gh-stack (installAgentSkills.tests.gh-stack)
- hunk (installAgentSkills.tests.hunk)
- installAgentSkills
- installAgentSkills.tests.dont-install-skills
- installAgentSkills.tests.install-skill
- installAgentSkills.tests.install-skill-skillBase
- installAgentSkills.tests.install-skills
- installAgentSkills.tests.symlink-install-skills
- worktrunk (installAgentSkills.tests.worktrunk)
- nixpkgs-manual
- nu_scripts

---

herdr
<pre>  error: stderr:
  _: /bin/cp: Operation not permitted

  error: the following command exited with error code 126:
  /bin/sh -c &quot;/bin/cp \&quot;\$1\&quot; \&quot;\$2\&quot; &amp;&amp; /usr/bin/ranlib \&quot;\$2\&quot;&quot; _ ./.zig-cache/o/f515eda05239da42467a285fe79d3b7c/libghostty-vt-static.a /nix/var/nix/builds/nix-52383-2065043198/source/vendor/libghostty-vt/.zig-cache/o/e40991c65a0ce4a37ea4ce0bea594ea0/0-libghostty-vt-fat.a

  Build Summary: 22/28 steps succeeded; 3 failed
  install transitive failure
  +- install generated to libghostty-vt.a transitive failure
     +- libtool ghostty-vt (libghostty-vt-fat.a) transitive failure
        +- ranlib ghostty-vt #0 (0-libghostty-vt-fat.a) failure
        +- ranlib ghostty-vt #1 (1-libghostty-vt-fat.a) failure
        +- ranlib ghostty-vt #2 (2-libghostty-vt-fat.a) failure

  error: the following build command failed with exit code 1:
  .zig-cache/o/d05230c8b0ca22d2cf37958e15a97357/build /nix/store/7p48xa0vxpn44y9g0y56iwcwc929img4-zig-0.15.2/bin/zig /nix/store/7p48xa0vxpn44y9g0y56iwcwc929img4-zig-0.15.2/lib/zig /nix/var/nix/builds/nix-52383-2065043198/source/vendor/libghostty-vt .zig-cache /nix/var/nix/builds/nix-52383-2065043198/tmp.jQv4vqv0av --seed 0x333f1912 -Zc30a49423ad0514d -Demit-lib-vt -Doptimize=ReleaseFast -Dsimd=true -Dtarget=aarch64-macos -Dversion-string=1.3.2-HEAD-+c5a21edfc -Demit-xcframework=false

  thread &#x27;main&#x27; (188842462) panicked at build.rs:81:5:
  zig build for vendored libghostty-vt failed: exit status: 1
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace</pre>
