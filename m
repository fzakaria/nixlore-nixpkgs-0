From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] jank: init at 0.1.0
Date: Fri, 24 Jul 2026 02:31:44 +0000
Message-ID: <543118.c5065572300@nixpkgs.nixlore.dev>
In-Reply-To: <543118@nixpkgs.nixlore.dev>
References: <543118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543118#issuecomment-5065572300
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/3c9d37de0eed98ece06a0c6fa03ac852a38d1b13) · 36a3fdf4d0b4ab51be97044744aeb1f31705bdd5 → 71375ceefb44f466b902b540a372a0e9c4edfc48

Expand this for a reproducible command.
```sh
npb --base 36a3fdf4d0b4ab51be97044744aeb1f31705bdd5 --head 31cd72fdba8fa052e437ce7e6879c4fe62def10f --patch 31cd72fdba8fa052e437ce7e6879c4fe62def10f...71375ceefb44f466b902b540a372a0e9c4edfc48 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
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
- `jank`

### `aarch64-linux`

➖ → ✅ · 1 package
- `jank`

### `aarch64-darwin`

➖ → ✅ · 1 package
- `jank`
