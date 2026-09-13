From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-language-tools: fix build for Rust 1.98
Date: Sun, 13 Sep 2026 16:38:05 +0000
Message-ID: <562940.c5654584755@nixpkgs.nixlore.dev>
In-Reply-To: <562940@nixpkgs.nixlore.dev>
References: <562940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562940#issuecomment-5654584755
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · bf62d8b571c7ad3c61f4c2d1df0de7d21f938ea0 → dd065049af951d2d5d57aa7ff744241a542cc4b9

Expand this for a reproducible command.
```sh
npb --base bf62d8b571c7ad3c61f4c2d1df0de7d21f938ea0 --head 6e28acef2382335671d7d4f513f4bc2f6a8058eb --patch 6e28acef2382335671d7d4f513f4bc2f6a8058eb...dd065049af951d2d5d57aa7ff744241a542cc4b9 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → ✅ · 1 package
- `vscode-extensions.gplane.wasm-language-tools`

❌ → ✅ · 1 package
- `wasm-language-tools`

### `aarch64-linux`

🚫 → ✅ · 1 package
- `vscode-extensions.gplane.wasm-language-tools`

❌ → ✅ · 1 package
- `wasm-language-tools`

### `aarch64-darwin`

🚫 → ✅ · 1 package
- `vscode-extensions.gplane.wasm-language-tools`

❌ → ✅ · 1 package
- `wasm-language-tools`
