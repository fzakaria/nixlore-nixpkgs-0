From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.{pycsdr,pydigiham}: fix build with GCC 16
Date: Sun, 08 Nov 2026 15:36:51 +0000
Message-ID: <584938.c6723449397@nixpkgs.nixlore.dev>
In-Reply-To: <584938@nixpkgs.nixlore.dev>
References: <584938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584938#issuecomment-6723449397
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 01aa71c0f5d50f4336598f53110e390b98667230 → 9a89501af26581f5ab025c4e677724f25e60773b
```sh
npb -s aarch64-linux -s aarch64-darwin --base 01aa71c0f5d50f4336598f53110e390b98667230 --head 3d4416f0984afc7c83dd3b0768810cbf182f6e0b --patch 3d4416f0984afc7c83dd3b0768810cbf182f6e0b...9a89501af26581f5ab025c4e677724f25e60773b
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

🚫 → ✅ · 2 packages
- `python313Packages.pydigiham`
- `python314Packages.pydigiham`

❌ → ✅ · 2 packages
- `python313Packages.pycsdr`
- `python314Packages.pycsdr`

### `aarch64-darwin`

No changes.
