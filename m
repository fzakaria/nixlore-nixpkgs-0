From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.setuptools-git-versioning: 3.0.1 -> 3.1.0, modernize
Date: Sun, 16 Aug 2026 21:24:59 +0000
Message-ID: <550827.c5309748299@nixpkgs.nixlore.dev>
In-Reply-To: <550827@nixpkgs.nixlore.dev>
References: <550827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550827#issuecomment-5309748299
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/fe59ce19dce823b608932cf3feb39e29fdaa0694) · 53fa73099316e69d0b47e5e1557570e61c83f75f → 8f52eb97a27492f4407710d98428e0886e1eb116

Expand this for a reproducible command.
```sh
npb --base 53fa73099316e69d0b47e5e1557570e61c83f75f --head 121046099dd8ee2376e41234d9daeaa073990d5b --patch 121046099dd8ee2376e41234d9daeaa073990d5b...8f52eb97a27492f4407710d98428e0886e1eb116 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

❌ → ❌ · 4 packages
- `python313Packages.kbcstorage`
- `python313Packages.pyprecice`
- `python314Packages.kbcstorage`
- `python314Packages.pyprecice`

✅ → ✅ · 24 packages
- `gcp-scanner`
- `joycond-cemuhook`
- `python313Packages.itkwasm-downsample-emscripten`
- `python313Packages.itkwasm-downsample-wasi`
- `python313Packages.itkwasm-downsample`
- `python313Packages.itkwasm-image-io-emscripten`
- `python313Packages.itkwasm-image-io-wasi`
- `python313Packages.itkwasm-image-io`
- `python313Packages.itkwasm`
- `python313Packages.multiscale-spatial-image`
- `python313Packages.ngff-zarr`
- `python313Packages.setuptools-git-versioning`
- `python313Packages.wasmtime`
- `python314Packages.itkwasm-downsample-emscripten`
- `python314Packages.itkwasm-downsample-wasi`
- `python314Packages.itkwasm-downsample`
- `python314Packages.itkwasm-image-io-emscripten`
- `python314Packages.itkwasm-image-io-wasi`
- `python314Packages.itkwasm-image-io`
- `python314Packages.itkwasm`
- `python314Packages.multiscale-spatial-image`
- `python314Packages.ngff-zarr`
- `python314Packages.setuptools-git-versioning`
- `python314Packages.wasmtime`

### `aarch64-linux`

❌ → ❌ · 4 packages
- `python313Packages.kbcstorage`
- `python313Packages.pyprecice`
- `python314Packages.kbcstorage`
- `python314Packages.pyprecice`

✅ → ✅ · 20 packages
- `gcp-scanner`
- `joycond-cemuhook`
- `python313Packages.itkwasm-downsample-emscripten`
- `python313Packages.itkwasm-downsample-wasi`
- `python313Packages.itkwasm-downsample`
- `python313Packages.itkwasm-image-io-emscripten`
- `python313Packages.itkwasm-image-io-wasi`
- `python313Packages.itkwasm-image-io`
- `python313Packages.itkwasm`
- `python313Packages.setuptools-git-versioning`
- `python313Packages.wasmtime`
- `python314Packages.itkwasm-downsample-emscripten`
- `python314Packages.itkwasm-downsample-wasi`
- `python314Packages.itkwasm-downsample`
- `python314Packages.itkwasm-image-io-emscripten`
- `python314Packages.itkwasm-image-io-wasi`
- `python314Packages.itkwasm-image-io`
- `python314Packages.itkwasm`
- `python314Packages.setuptools-git-versioning`
- `python314Packages.wasmtime`

### `aarch64-darwin`

❌ → ❌ · 4 packages
- `python313Packages.kbcstorage`
- `python313Packages.pyprecice`
- `python314Packages.kbcstorage`
- `python314Packages.pyprecice`

✅ → ✅ · 19 packages
- `gcp-scanner`
- `python313Packages.itkwasm-downsample-emscripten`
- `python313Packages.itkwasm-downsample-wasi`
- `python313Packages.itkwasm-downsample`
- `python313Packages.itkwasm-image-io-emscripten`
- `python313Packages.itkwasm-image-io-wasi`
- `python313Packages.itkwasm-image-io`
- `python313Packages.itkwasm`
- `python313Packages.setuptools-git-versioning`
- `python313Packages.wasmtime`
- `python314Packages.itkwasm-downsample-emscripten`
- `python314Packages.itkwasm-downsample-wasi`
- `python314Packages.itkwasm-downsample`
- `python314Packages.itkwasm-image-io-emscripten`
- `python314Packages.itkwasm-image-io-wasi`
- `python314Packages.itkwasm-image-io`
- `python314Packages.itkwasm`
- `python314Packages.setuptools-git-versioning`
- `python314Packages.wasmtime`
