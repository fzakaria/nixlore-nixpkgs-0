From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] garage: enable on darwin, move to by-name
Date: Mon, 09 Nov 2026 10:29:19 +0000
Message-ID: <585360.c6737763372@nixpkgs.nixlore.dev>
In-Reply-To: <585360@nixpkgs.nixlore.dev>
References: <585360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585360#issuecomment-6737763372
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · b5e783909cfbe48774a5cdd5869487d7388d2cd0 → da94e00dee59f9c562068a55fb5b03efc75bff05

Expand this for a reproducible command.
```sh
npb --base b5e783909cfbe48774a5cdd5869487d7388d2cd0 --head 13c76696c889a751f83ba59fe6f74b7bb51b79dd --patch 13c76696c889a751f83ba59fe6f74b7bb51b79dd...da94e00dee59f9c562068a55fb5b03efc75bff05 --no-tests -s x86_64-linux -s aarch64-darwin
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

### `aarch64-darwin`

⏩ → ✅ · 1 package
- `garage_2`
