From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.amaranth: relax pyvcd dep
Date: Fri, 23 Oct 2026 23:38:00 +0000
Message-ID: <577811.c6376903947@nixpkgs.nixlore.dev>
In-Reply-To: <577811@nixpkgs.nixlore.dev>
References: <577811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577811#issuecomment-6376903947
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · 009e9487cedf13de4163bbf046f342b0ce3f5767 → b32d1203bbf00b9e7d67220a8e503c02e6987c74

Expand this for a reproducible command.
```sh
npb --base 009e9487cedf13de4163bbf046f342b0ce3f5767 --head 9d35fe154a38528a2c38260393db015112c1fe11 --patch 9d35fe154a38528a2c38260393db015112c1fe11...b32d1203bbf00b9e7d67220a8e503c02e6987c74 -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → ✅ · 12 packages
- `cynthion`
- `glasgow`
- `python313Packages.amaranth-boards`
- `python313Packages.amaranth-soc`
- `python313Packages.cynthion`
- `python313Packages.luna-soc`
- `python313Packages.luna-usb`
- `python314Packages.amaranth-boards`
- `python314Packages.amaranth-soc`
- `python314Packages.cynthion`
- `python314Packages.luna-soc`
- `python314Packages.luna-usb`

❌ → ✅ · 2 packages
- `python313Packages.amaranth`
- `python314Packages.amaranth`
