From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: strip codex-voice-host
Date: Fri, 16 Oct 2026 01:29:47 +0000
Message-ID: <574525.c6205952567@nixpkgs.nixlore.dev>
In-Reply-To: <574525@nixpkgs.nixlore.dev>
References: <574525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574525#issuecomment-6205952567
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · d1c92bb2246856948aab01e376e3a928b4a53bcb → 4e80bbca47f2fd4a3ed320f55b690fb32ebca634

Expand this for a reproducible command.
```sh
npb --base d1c92bb2246856948aab01e376e3a928b4a53bcb --head 77d2ee0ea0d210eee42b458819e9cea9ec1ff6f1 --patch 77d2ee0ea0d210eee42b458819e9cea9ec1ff6f1...4e80bbca47f2fd4a3ed320f55b690fb32ebca634 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 6 packages
- `chatgpt`
- `codex-acp`
- `codex.tests.app-server-daemon`
- `codex.tests.voice-runtime`
- `codex`
- `t3code`

### `aarch64-linux`

✅ → ✅ · 6 packages
- `chatgpt`
- `codex-acp`
- `codex.tests.app-server-daemon`
- `codex.tests.voice-runtime`
- `codex`
- `t3code`

### `aarch64-darwin`

✅ → ✅ · 4 packages
- `codex-acp`
- `codex.tests.voice-runtime`
- `codex`
- `t3code`
