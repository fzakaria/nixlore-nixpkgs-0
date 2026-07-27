From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wfview: fix build on Qt 6.11.1
Date: Mon, 27 Jul 2026 12:44:41 +0000
Message-ID: <543974.c5091446111@nixpkgs.nixlore.dev>
In-Reply-To: <543974@nixpkgs.nixlore.dev>
References: <543974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543974#issuecomment-5091446111
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 4542486eefa7b574f87d04e1e73f4d48308ff99f → a44cb2f821a6bcd3bcc80f23cb96a4193fd5d2e1

Expand this for a reproducible command.
```sh
npb --base 4542486eefa7b574f87d04e1e73f4d48308ff99f --head 7d623801ddef35cda66c4a8ae9e851050ae4c871 --patch 7d623801ddef35cda66c4a8ae9e851050ae4c871...a44cb2f821a6bcd3bcc80f23cb96a4193fd5d2e1 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ✅ · 1 package
- `wfview`

### `aarch64-linux`

❌ → ✅ · 1 package
- `wfview`

### `aarch64-darwin`

❌ → ✅ · 1 package
- `wfview`
