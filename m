From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dunamai: 1.26.2 -> 1.26.3
Date: Thu, 15 Oct 2026 13:54:38 +0000
Message-ID: <574373.c6193781752@nixpkgs.nixlore.dev>
In-Reply-To: <574373@nixpkgs.nixlore.dev>
References: <574373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574373#issuecomment-6193781752
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And confirming the fix with Git with breaking changes:

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · f4971bab7600a96f13743a41e00f63c8b53fa213 → 8da91233079eb6218209b2321b21773b0fc19117

Expand this for a reproducible command.
```sh
npb --base f4971bab7600a96f13743a41e00f63c8b53fa213 --head f4971bab7600a96f13743a41e00f63c8b53fa213 --patch f4971bab7600a96f13743a41e00f63c8b53fa213...8da91233079eb6218209b2321b21773b0fc19117 --overlay 'final: prev: { git = prev.git.override { withBreakingChanges = true; }; }' -p python313Packages.dunamai -p python314Packages.dunamai -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ✅ · 2 packages
- `python313Packages.dunamai`
- `python314Packages.dunamai`
