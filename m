From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtksourceviewmm4: drop
Date: Thu, 10 Sep 2026 23:56:38 +0000
Message-ID: <559998.c5627142677@nixpkgs.nixlore.dev>
In-Reply-To: <559998@nixpkgs.nixlore.dev>
References: <559998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559998#issuecomment-5627142677
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No breakage:

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 7de9926b004901f172e4fc5a1ea72da556267c3b → 0a3c210c39d5f9a53ac4e14c0d5d0c59b28f5dc8

Expand this for a reproducible command.
```sh
npb --base 7de9926b004901f172e4fc5a1ea72da556267c3b --head 788abaa60bf3f74e48c3a37a2b8f91ca15f033bc --patch 788abaa60bf3f74e48c3a37a2b8f91ca15f033bc...0a3c210c39d5f9a53ac4e14c0d5d0c59b28f5dc8 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ➖ · 1 package
- `gtksourceviewmm4`

### `aarch64-linux`

✅ → ➖ · 1 package
- `gtksourceviewmm4`

### `aarch64-darwin`

⏩ → ➖ · 1 package
- `gtksourceviewmm4`
