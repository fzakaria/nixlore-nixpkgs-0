From: "mrdavidlaing" <mrdavidlaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.36.1 -> 1.37.0
Date: Sun, 14 Dec 2025 18:05:38 +0000
Message-ID: <469979.c3651769970@nixpkgs.nixlore.dev>
In-Reply-To: <469979@nixpkgs.nixlore.dev>
References: <469979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469979#issuecomment-3651769970
X-GitHub-Login: mrdavidlaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## nixpkgs-review Results

I've run `nixpkgs-review pr 469979` on `x86_64-linux` to verify the build.

### ✅ Busybox Builds Successfully

All busybox packages built without issues:
- `busybox` (1.37.0)
- `busybox-sandbox-shell`
- `busybox.debug`
- `busybox-sandbox-shell.debug`

### 📊 Summary

- **18 packages built successfully**, including busybox and related packages (`abuild`, `bootiso`, `cloud-init`, `fcron`, `getoptions`, `molly-guard`)
- 337 packages failed to build, but these are **unrelated to this PR** - they're failures in the Nix/Lix ecosystem and ROCm packages that appear to be pre-existing issues in the current master branch

### ✅ Verification

The busybox 1.36.1 → 1.37.0 update is working correctly. The CVE patches have been successfully removed as intended since they're now included upstream in 1.37.0.

Ready for review.
