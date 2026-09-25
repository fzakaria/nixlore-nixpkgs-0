From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icinga2-agent: restore backwards compatibility
Date: Fri, 25 Sep 2026 11:27:15 +0000
Message-ID: <507434.r5317086479@nixpkgs.nixlore.dev>
In-Reply-To: <507434@nixpkgs.nixlore.dev>
References: <507434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507434#pullrequestreview-5317086479
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Per https://github.com/NixOS/nixpkgs/tree/master/pkgs#overrideattrs-and-overridepythonattrs, we shouldn't be adding new uses of `overrideAttrs`, even in simple and straightforward cases like this.  Add a `pname` argument to the `icinga2` function definition and just use `override`, then this should be good to go IMO.

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 34ca302a9572963c02e385c056be37c85ff51b77 → 34ca302a9572963c02e385c056be37c85ff51b77\*

Expand this for a reproducible command.
```sh
npb --base 34ca302a9572963c02e385c056be37c85ff51b77 --head 34ca302a9572963c02e385c056be37c85ff51b77 --patch cfa6d66e717adbdff5a4a35e49aeaf579336e216...3f22d053d1c9e14e6e70ed6c53b9a488fd13e768 -s x86_64-linux -s aarch64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

No changes.

### `aarch64-linux`

No changes.
