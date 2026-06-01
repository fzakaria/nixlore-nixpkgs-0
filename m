From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ponyc: 0.60.6 -> 0.64.0
Date: Mon, 01 Jun 2026 03:07:40 +0000
Message-ID: <523264.c4589231271@nixpkgs.nixlore.dev>
In-Reply-To: <523264@nixpkgs.nixlore.dev>
References: <523264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523264#issuecomment-4589231271
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Building format -> /nix/store/194pmxhqymfnx20fsv42cpb5qf7x4sq7-ponyc-0.64.0/lib/pony/0.64.0/packages/format
Building ../semver/utils -> /build/source/corral/semver/utils
Building ../util -> /build/source/corral/util
Building ../vcs -> /build/source/corral/vcs
Building debug -> /nix/store/194pmxhqymfnx20fsv42cpb5qf7x4sq7-ponyc-0.64.0/lib/pony/0.64.0/packages/debug
Building ../semver/range -> /build/source/corral/semver/range
Building ../version -> /build/source/corral/semver/version
Building ../semver/solver -> /build/source/corral/semver/solver
Building ../archive -> /build/source/corral/archive
Building ../mort -> /build/source/corral/mort
Error:
/build/source/corral/semver/version/compare_versions.pony:32:5: match is exhaustive, the else clause is unreachable
    match (p1, p2)
    ^
    Info:
    /build/source/corral/semver/version/compare_versions.pony:38:7: unreachable code
          Equal // should never get here but compiler complains without it
          ^
```

Yup, still an issue.
