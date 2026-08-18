From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] matrix-hookshot: 7.3.2 -> 7.4.0
Date: Tue, 18 Aug 2026 21:05:25 +0000
Message-ID: <553726.c5334050263@nixpkgs.nixlore.dev>
In-Reply-To: <553726@nixpkgs.nixlore.dev>
References: <553726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553726#issuecomment-5334050263
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/fe59ce19dce823b608932cf3feb39e29fdaa0694) · b708157eca9122bd399151b4450efaa3a8509376 → 721ec08866b4c1d77583e353aeac1988f260ee1f

Expand this for a reproducible command.
```sh
npb --base b708157eca9122bd399151b4450efaa3a8509376 --head bb5d754b352e39d6165899c4cf495dc42fb233c7 --patch bb5d754b352e39d6165899c4cf495dc42fb233c7...721ec08866b4c1d77583e353aeac1988f260ee1f -s x86_64-linux -s aarch64-linux -s aarch64-darwin -s x86_64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 1 package
- `matrix-hookshot`

### `aarch64-linux`

✅ → ✅ · 1 package
- `matrix-hookshot`

### `aarch64-darwin`

⏩ → ✅ · 1 package
- `matrix-hookshot`

### `x86_64-darwin`

⏩ → ✅ · 1 package
- `matrix-hookshot`
