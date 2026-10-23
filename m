From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove `rocqPackages` sub-attributes
Date: Fri, 23 Oct 2026 10:35:07 +0000
Message-ID: <562312.r5627064691@nixpkgs.nixlore.dev>
In-Reply-To: <562312@nixpkgs.nixlore.dev>
References: <562312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562312#pullrequestreview-5627064691
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree there don't seem to be any breakages now, thank you!

I'm not sufficiently familiar with how `coqPackages`/`rcoqPackages` are used in practice to know whether this might be a breaking change that needs documenting in the release notes.  That means I'm not comfortable merging this myself this close to the 26.11 release being cut. I don't think that should prevent another committer who's more confident from doing that merge.

Alternatively, if there were release notes, that *might* be sufficient for me to be comfortable merging before 26.11 is branched. Or I reckon I'd be comfortable merging as-is after 26.11 is branched, on the basis that if this does introduce unexpected problems for downstream Nixpkgs users, there'll be ~six months for those problems to be raised before they impact a stable release.

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 3815ddf6123bca2f14ccdd068d57d909847a7316 → dd9bc6630f1b9d75dd47307e818fa94da7d7fb49

Expand this for a reproducible command.
```sh
npb --base 3815ddf6123bca2f14ccdd068d57d909847a7316 --head 3e51a05b6d844d33ca1b8ba1b0ad5fdae5c1b4da --patch 3e51a05b6d844d33ca1b8ba1b0ad5fdae5c1b4da...dd9bc6630f1b9d75dd47307e818fa94da7d7fb49 -s aarch64-linux -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

No changes.

### `x86_64-linux`

No changes.
