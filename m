From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {super,prusa}-slicer: split package definitions
Date: Sun, 01 Nov 2026 21:06:36 +0000
Message-ID: <581801.c6563884574@nixpkgs.nixlore.dev>
In-Reply-To: <581801@nixpkgs.nixlore.dev>
References: <581801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581801#issuecomment-6563884574
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · d357a2b54f0b6dc4aeb4e993190a52cf151b6f24 → 294a9509a85bfb978203753228de61bd03345935

Expand this for a reproducible command.
```sh
npb --base d357a2b54f0b6dc4aeb4e993190a52cf151b6f24 --head 294a9509a85bfb978203753228de61bd03345935 -s aarch64-linux -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

✅ → ✅ · 4 packages (3 unique)
- `prusa-slicer`
- `super-slicer-beta`
- `super-slicer` = `super-slicer-latest`

➖ → ✅ · 2 packages
- `nanosvg-fltk`
- `wxwidgets-prusa3d`

### `x86_64-linux`

✅ → ✅ · 4 packages (3 unique)
- `prusa-slicer`
- `super-slicer-beta`
- `super-slicer` = `super-slicer-latest`

➖ → ✅ · 2 packages
- `nanosvg-fltk`
- `wxwidgets-prusa3d`
