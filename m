From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.repro-zipfile: init at 0.4.1
Date: Fri, 24 Jul 2026 11:31:06 +0000
Message-ID: <544912.c5069358134@nixpkgs.nixlore.dev>
In-Reply-To: <544912@nixpkgs.nixlore.dev>
References: <544912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544912#issuecomment-5069358134
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/3c9d37de0eed98ece06a0c6fa03ac852a38d1b13) · 4a986ad9899aa70669985596390a2936ce1659c6 → f4a9749b636ed0799580f96814d6ad2d6b56e6e0

Expand this for a reproducible command.
```sh
npb --base 4a986ad9899aa70669985596390a2936ce1659c6 --head ba757b663d4efee5fb455da18c0eea80c74a1df5 --patch ba757b663d4efee5fb455da18c0eea80c74a1df5...f4a9749b636ed0799580f96814d6ad2d6b56e6e0 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → ✅ · 2 packages
- `python313Packages.repro-zipfile`
- `python314Packages.repro-zipfile`

### `aarch64-linux`

➖ → ✅ · 2 packages
- `python313Packages.repro-zipfile`
- `python314Packages.repro-zipfile`

### `aarch64-darwin`

➖ → ✅ · 2 packages
- `python313Packages.repro-zipfile`
- `python314Packages.repro-zipfile`
