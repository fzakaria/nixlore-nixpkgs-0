From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatten-references-graph: add reorder DSL primitive for explicit flatten order
Date: Thu, 23 Jul 2026 15:17:41 +0000
Message-ID: <544325.c5060148517@nixpkgs.nixlore.dev>
In-Reply-To: <544325@nixpkgs.nixlore.dev>
References: <544325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544325#issuecomment-5060148517
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/3c9d37de0eed98ece06a0c6fa03ac852a38d1b13) · baa4b7eb7b75fda80c2428fa83bb3ef5fc4a9ffe → 9f3bcfbfe6dabbb9b41344ac5eb57ac2b81f39f5

Expand this for a reproducible command.
```sh
npb --base baa4b7eb7b75fda80c2428fa83bb3ef5fc4a9ffe --head 8c91a71d13451abc40eb9dae8910f972f979852f --patch 8c91a71d13451abc40eb9dae8910f972f979852f...9f3bcfbfe6dabbb9b41344ac5eb57ac2b81f39f5 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 2 packages (1 unique)
- `flattenReferencesGraph` = `flatten-references-graph`

### `aarch64-linux`

✅ → ✅ · 2 packages (1 unique)
- `flattenReferencesGraph` = `flatten-references-graph`

### `aarch64-darwin`

✅ → ✅ · 2 packages (1 unique)
- `flattenReferencesGraph` = `flatten-references-graph`
