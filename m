From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: 704 -> 710
Date: Fri, 18 Sep 2026 11:58:44 +0000
Message-ID: <564373.c5729649445@nixpkgs.nixlore.dev>
In-Reply-To: <564373@nixpkgs.nixlore.dev>
References: <564373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564373#issuecomment-5729649445
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Expand this for a reproducible command.
```sh
npb --base 152f4985fc74823ed69318c92c10e80ce15ac509 --head 9e597d73df3d79c9936c4824c99ca1031b17382d --patch 9e597d73df3d79c9936c4824c99ca1031b17382d...fb0f7b5e70246c59f7de0a401513549ed175a434 -p less -p gzip -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 3 packages
- `gzip.tests.makecheck`
- `gzip`
- `less`

### `aarch64-linux`

✅ → ✅ · 3 packages
- `gzip.tests.makecheck`
- `gzip`
- `less`

### `aarch64-darwin`

✅ → ✅ · 3 packages
- `gzip.tests.makecheck`
- `gzip`
- `less`
