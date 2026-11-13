From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-lfs: use upstream patch to build against Git v3
Date: Fri, 13 Nov 2026 11:20:42 +0000
Message-ID: <587608.c6851327102@nixpkgs.nixlore.dev>
In-Reply-To: <587608@nixpkgs.nixlore.dev>
References: <587608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587608#issuecomment-6851327102
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`npb` output for `git-lfs` on its own, with an overlay to enable breaking changes on Git:

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · d4f25a3e562008648d45bcf2d70bcc7422cad84e → 17ddc22bbd238154eb40106e6f465e72f394516b

Expand this for a reproducible command.
```sh
npb --base d4f25a3e562008648d45bcf2d70bcc7422cad84e --head 17ddc22bbd238154eb40106e6f465e72f394516b --overlay 'final: prev: { git = prev.git.override { withBreakingChanges = true; }; }' -p git-lfs -s aarch64-linux -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

❌ → ✅ · 1 package
- `git-lfs`

### `x86_64-linux`

❌ → ✅ · 1 package
- `git-lfs`
