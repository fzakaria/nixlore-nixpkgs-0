From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npb: init at 1.0.0
Date: Wed, 26 Aug 2026 11:30:18 +0000
Message-ID: <556676.r5029849980@nixpkgs.nixlore.dev>
In-Reply-To: <556676@nixpkgs.nixlore.dev>
References: <556676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556676#pullrequestreview-5029849980
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Amazing, thank you for doing this! This PR looks good to me. I believe @yvnth is correct about `strictDeps` here. I also ran this PR on itself as a smoke check.

Expand this for an `npb` report from running this PR on itself.
## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · 172bfd4d540eda0a65ec1e090e40295b960e15e5 → 2f364bf6308286fc9665d8ef6c5796e014d006f8

Expand this for a reproducible command.
```sh
npb --base 172bfd4d540eda0a65ec1e090e40295b960e15e5 --head ac6b2166e7a9375683b8e98f860f273222337b16 --patch ac6b2166e7a9375683b8e98f860f273222337b16...2f364bf6308286fc9665d8ef6c5796e014d006f8 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 1 package
- `npb`

### `aarch64-linux`

➖ → ✅ · 1 package
- `npb`

### `aarch64-darwin`

➖ → ✅ · 1 package
- `npb`

@dtomvan @mdaniels5757 I wanted to ping you just as a heads up, since this would supercede #546792.

@pbsds would you be willing to merge this?

Reviewed-by: samestep <samestep@users.noreply.github.com>
