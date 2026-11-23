From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl{,_4_2,_4_3}: back-apply security patch
Date: Mon, 23 Nov 2026 16:14:08 +0000
Message-ID: <592173.c7106820010@nixpkgs.nixlore.dev>
In-Reply-To: <592173@nixpkgs.nixlore.dev>
References: <592173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592173#issuecomment-7106820010
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just the specific packages:

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 0dc498bfe49baeb18b0f9891e800b53bb2603193 → 739806a25fe288c0d39f1bc0dd17930a385ee781

Expand this for a reproducible command.
```sh
npb --base 0dc498bfe49baeb18b0f9891e800b53bb2603193 --head 739806a25fe288c0d39f1bc0dd17930a385ee781 -p libressl -p libressl_4_2 -p libressl_4_3 -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 3 packages (2 unique)
- `libressl_4_3`
- `libressl` = `libressl_4_2`
