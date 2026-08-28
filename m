From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyfakefs: remove pandas from nativeCheckInputs by default, modernize
Date: Fri, 28 Aug 2026 08:46:25 +0000
Message-ID: <548434.r5049456907@nixpkgs.nixlore.dev>
In-Reply-To: <548434@nixpkgs.nixlore.dev>
References: <548434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548434#pullrequestreview-5049456907
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes LGTM. I sorta wish there were a better way to do the self-reference, ideally just using `finalAttrs.finalPackage` but that's _well_ out of scope for this PR!

## [`npb`](https://github.com/me-and/nixcfg/blob/3b8890e7416b13d3e7371eb8e3c7223a72c09d54/pkgs/npb.nix) · ac6b2166e7a9375683b8e98f860f273222337b16 → 39dfd99e22bdec40a2ff970de82615d4e42b1a4a

Expand this for a reproducible command.
```sh
npb --base ac6b2166e7a9375683b8e98f860f273222337b16 --head 55bef4e745a951cbf71ffd035a68b5ac54e09323 --patch 55bef4e745a951cbf71ffd035a68b5ac54e09323...39dfd99e22bdec40a2ff970de82615d4e42b1a4a -p python3Packages.pyfakefs -p python311Packages.pyfakefs -p python312Packages.pyfakefs -p python313Packages.pyfakefs -p python314Packages.pyfakefs -p python315Packages.pyfakefs -p pypy3Packages.pyfakefs -p pypy310Packages.pyfakefs -p pypy311Packages.pyfakefs -s aarch64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

➖ → 🚫 · 5 packages (4 unique)
- `pypy310Packages.pyfakefs.tests.extra`
- `pypy3Packages.pyfakefs.tests.extra` = `pypy311Packages.pyfakefs.tests.extra`
- `python311Packages.pyfakefs.tests.extra`
- `python315Packages.pyfakefs.tests.extra`

🚫 → 🚫 · 1 package
- `pypy310Packages.pyfakefs`

✅ → ✅ · 4 packages (3 unique)
- `python312Packages.pyfakefs`
- `python313Packages.pyfakefs`
- `python3Packages.pyfakefs` = `python314Packages.pyfakefs`

➖ → ✅ · 4 packages (3 unique)
- `python312Packages.pyfakefs.tests.extra`
- `python313Packages.pyfakefs.tests.extra`
- `python3Packages.pyfakefs.tests.extra` = `python314Packages.pyfakefs.tests.extra`

🚫 → ✅ · 4 packages (3 unique)
- `pypy3Packages.pyfakefs` = `pypy311Packages.pyfakefs`
- `python311Packages.pyfakefs`
- `python315Packages.pyfakefs`

Reviewed-by: me-and <me-and@users.noreply.github.com>
