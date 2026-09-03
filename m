From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 152.0.7977.75 -> 152.0.7977.82
Date: Thu, 03 Sep 2026 22:16:18 +0000
Message-ID: <559657.r5107353244@nixpkgs.nixlore.dev>
In-Reply-To: <559657@nixpkgs.nixlore.dev>
References: <559657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559657#pullrequestreview-5107353244
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on x86_64-linux. Thanks!

---

## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · 35c6c0963e7ec04cae64e0600672f9dea745018e → 27973cf344fc756f9ec8f9ba0811184164c69cd9

Expand this for a reproducible command.
```sh
npb --base 35c6c0963e7ec04cae64e0600672f9dea745018e --head e932db2c92b4bc05d5c9a3c3146ee1aeae2f7d1f --patch e932db2c92b4bc05d5c9a3c3146ee1aeae2f7d1f...27973cf344fc756f9ec8f9ba0811184164c69cd9 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 3 packages
- `google-chrome.tests.version`
- `google-chrome`
- `netflix`

### `aarch64-linux`

✅ → ✅ · 3 packages
- `google-chrome.tests.version`
- `google-chrome`
- `netflix`

### `aarch64-darwin`

✅ → ✅ · 3 packages
- `google-chrome.tests.version`
- `google-chrome`
- `netflix`

Reviewed-by: mdaniels5757 <mdaniels5757@users.noreply.github.com>
