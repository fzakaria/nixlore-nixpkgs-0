From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quickjs: 2025-09-13-2 -> 2026-06-04, unmark as insecure
Date: Fri, 24 Jul 2026 11:28:42 +0000
Message-ID: <545059.c5069340822@nixpkgs.nixlore.dev>
In-Reply-To: <545059@nixpkgs.nixlore.dev>
References: <545059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545059#issuecomment-5069340822
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/3c9d37de0eed98ece06a0c6fa03ac852a38d1b13) · ed4769576d659d5ea51f8ad75e3e9a458629c1c1 → eca990e6dc873f1ab7bcc982a1f03bb2e2f88f17

Expand this for a reproducible command.
```sh
npb --base ed4769576d659d5ea51f8ad75e3e9a458629c1c1 --head feb59cef2b3421702f9972cf7ea4835a45ecef8b --patch feb59cef2b3421702f9972cf7ea4835a45ecef8b...eca990e6dc873f1ab7bcc982a1f03bb2e2f88f17 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

⏩ → ❌ · 2 packages
- `python313Packages.quickjs`
- `python314Packages.quickjs`

➖ → 🚫 · 2 packages
- `python313Packages.llm-tools-quickjs.tests.llm-tools-quickjs`
- `python314Packages.llm-tools-quickjs.tests.llm-tools-quickjs`

⏩ → 🚫 · 2 packages
- `python313Packages.llm-tools-quickjs`
- `python314Packages.llm-tools-quickjs`

➖ → ✅ · 1 package
- `quickjs.tests.version`

⏩ → ✅ · 3 packages
- `quickjs`
- `tic-80`
- `wallrizz`

### `aarch64-linux`

⏩ → ❌ · 2 packages
- `python313Packages.quickjs`
- `python314Packages.quickjs`

➖ → 🚫 · 2 packages
- `python313Packages.llm-tools-quickjs.tests.llm-tools-quickjs`
- `python314Packages.llm-tools-quickjs.tests.llm-tools-quickjs`

⏩ → 🚫 · 2 packages
- `python313Packages.llm-tools-quickjs`
- `python314Packages.llm-tools-quickjs`

➖ → ✅ · 1 package
- `quickjs.tests.version`

⏩ → ✅ · 3 packages
- `quickjs`
- `tic-80`
- `wallrizz`

### `aarch64-darwin`

⏩ → ❌ · 2 packages
- `python313Packages.quickjs`
- `python314Packages.quickjs`

➖ → 🚫 · 2 packages
- `python313Packages.llm-tools-quickjs.tests.llm-tools-quickjs`
- `python314Packages.llm-tools-quickjs.tests.llm-tools-quickjs`

⏩ → 🚫 · 2 packages
- `python313Packages.llm-tools-quickjs`
- `python314Packages.llm-tools-quickjs`

➖ → ✅ · 1 package
- `quickjs.tests.version`

⏩ → ✅ · 3 packages
- `quickjs`
- `tic-80`
- `wallrizz`
