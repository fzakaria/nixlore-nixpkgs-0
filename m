From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gzip: 1.14 -> 1.15
Date: Tue, 22 Sep 2026 23:58:05 +0000
Message-ID: <565552.c5786474549@nixpkgs.nixlore.dev>
In-Reply-To: <565552@nixpkgs.nixlore.dev>
References: <565552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565552#issuecomment-5786474549
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 05100b0144a424a07a6f009c5cb58acc035bc21e → e5441cffa62a936e9832f22cb523bbbf3f5832e6

Expand this for a reproducible command.
```sh
npb --base 05100b0144a424a07a6f009c5cb58acc035bc21e --head 5e98dfece674dda8e1d7e2cb61ebf6ef7fc4fbc7 --patch 5e98dfece674dda8e1d7e2cb61ebf6ef7fc4fbc7...e5441cffa62a936e9832f22cb523bbbf3f5832e6 -p less -p gzip -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `gzip.tests.makecheck`
- `gzip`
- `less`

### `aarch64-linux`

✅ → ✅ · 3 packages
- `gzip.tests.makecheck`
- `gzip`
- `less`

### `aarch64-darwin`

✅ → ✅ · 3 packages
- `gzip.tests.makecheck`
- `gzip`
- `less`
