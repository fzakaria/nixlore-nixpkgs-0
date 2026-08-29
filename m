From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages: fix makeWrapperArgs
Date: Sat, 29 Aug 2026 00:16:37 +0000
Message-ID: <555828.c5459101799@nixpkgs.nixlore.dev>
In-Reply-To: <555828@nixpkgs.nixlore.dev>
References: <555828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555828#issuecomment-5459101799
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.0.0) · b5ba00d6e6b335eb5c98bc04882b0743e0ddaba5 → ac28b05cae9991db89bc8daca8136eb09d025da1

Expand this for a reproducible command.
```sh
npb --base b5ba00d6e6b335eb5c98bc04882b0743e0ddaba5 --head ac28b05cae9991db89bc8daca8136eb09d025da1 -s aarch64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

🚫 → 🚫 · 11 packages
- `adscan`
- `froide-govplan.tests.froide-govplan`
- `froide-govplan`
- `froide`
- `inventree`
- `python313Packages.dnachisel`
- `python313Packages.luigi`
- `python313Packages.md2pdf`
- `python313Packages.swh-export`
- `python314Packages.swh-export`
- `swh`

✅ → ✅ · 5 packages
- `luigi`
- `pynitrokey`
- `python313Packages.pynitrokey`
- `python314Packages.luigi`
- `python314Packages.pynitrokey`

🚫 → ✅ · 17 packages
- `ddsmt`
- `dnf4`
- `md2pdf`
- `python313Packages.django-silk`
- `python313Packages.django-weasyprint`
- `python313Packages.flametree`
- `python313Packages.presenterm-export`
- `python313Packages.trytond`
- `python314Packages.django-silk`
- `python314Packages.django-weasyprint`
- `python314Packages.dnachisel`
- `python314Packages.flametree`
- `python314Packages.md2pdf`
- `python314Packages.presenterm-export`
- `python314Packages.trytond`
- `render50`
- `trytond`

❌ → ✅ · 8 packages (6 unique)
- `dnf-plugins-core` = `python314Packages.dnf-plugins-core`
- `gprof2dot` = `python314Packages.gprof2dot`
- `python313Packages.dnf-plugins-core`
- `python313Packages.gprof2dot`
- `python313Packages.weasyprint`
- `python314Packages.weasyprint`
