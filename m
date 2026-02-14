From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: update aarch64-unknown-linux-gnu bootstrap-files
Date: Sat, 14 Feb 2026 20:38:44 +0000
Message-ID: <489675.r3802591750@nixpkgs.nixlore.dev>
In-Reply-To: <489675@nixpkgs.nixlore.dev>
References: <489675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489675#pullrequestreview-3802591750
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hash mismatch?

```
> curl -L http://tarballs.nixos.org/stdenv/aarch64-unknown-linux-gnu/a1bab9e494f5f4939442a57a58d0449a109593fe/busybox | sha256sum
bb14807aab974965cbd6f766b26edd86a41f5a60b0bff6ca290ae797d4f6fb41  -
> nix hash convert --hash-algo sha256 bb14807aab974965cbd6f766b26edd86a41f5a60b0bff6ca290ae797d4f6fb41
sha256-uxSAequXSWXL1vdmsm7dhqQfWmCwv/bKKQrnl9T2+0E=
```
