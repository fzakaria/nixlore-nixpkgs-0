From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octavePackages.{buildOctavePackage: allow specifying inputs for package tests, image: fix tests}
Date: Tue, 17 Mar 2026 21:37:19 +0000
Message-ID: <494226.c4078149674@nixpkgs.nixlore.dev>
In-Reply-To: <494226@nixpkgs.nixlore.dev>
References: <494226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494226#issuecomment-4078149674
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 494226  -a octavePackages.image.passthru.tests`
Commit: [`4ab8ef78eca226ccb0d2e9a6eddb32e6918cefb8`](https://github.com/NixOS/nixpkgs/commit/4ab8ef78eca226ccb0d2e9a6eddb32e6918cefb8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ab8ef78eca226ccb0d2e9a6eddb32e6918cefb8..pull/494226/head))
Merge: [`ba0d80404fb5b327bd13b8aec119fb914238e89d`](https://github.com/NixOS/nixpkgs/commit/ba0d80404fb5b327bd13b8aec119fb914238e89d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23217391893

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-494226-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8d704xdnbyahmxin0vvhs0fs81l145yl-nixpkgs-manual-26.05 \
  /nix/store/ywb52cddqjvz23nzg4bqm3823dig4zk7-octave-11.1.0-image-2.18.2 \
  /nix/store/l95xdr0bz0rqv3rgsbmdb9c9r8859pfx-octave-11.1.0-image-2.18.2-pkg-install
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- octavePackages.image.passthru.tests.testOctavePkgTests

  :white_check_mark: 3 packages built:

- nixpkgs-manual
- octavePackages.image
- octavePackages.image.passthru.tests.testOctaveBuildEnv

---

Error logs: `x86_64-linux`

octavePackages.image.passthru.tests.testOctavePkgTests
<pre>
Summary:

  PASS                             2346
  FAIL                                0
  XFAIL (expected failure)           35

See the file /build/fntests.log for additional details.

XFAIL items are known bugs or expected failures.
Bug report numbers may be found in the log file:
/build/fntests.log
Please help improve Octave by contributing fixes for them.

43 (of 200) .m files have no tests.

Please help improve Octave by contributing tests for these files
(see the list in the file /build/fntests.log).

Test failures detected in output.</pre>
