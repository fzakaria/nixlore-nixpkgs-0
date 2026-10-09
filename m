From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tzdata: 2026.4 -> 2026.5
Date: Fri, 09 Oct 2026 21:27:20 +0000
Message-ID: <570147.c6089542052@nixpkgs.nixlore.dev>
In-Reply-To: <570147@nixpkgs.nixlore.dev>
References: <570147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570147#issuecomment-6089542052
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 19f0155bb242faf77ae4f00581ad0d778a1cfe50 → c9a47569680c907e704df6f0dcdc0b978617462c

Expand this for a reproducible command.
```sh
npb --base 19f0155bb242faf77ae4f00581ad0d778a1cfe50 --head c9a47569680c907e704df6f0dcdc0b978617462c -p python313Packages.arrow -p python313Packages.django -p python313Packages.faker -p python313Packages.hypothesis -p python313Packages.pandas -p python313Packages.protobuf -p python313Packages.pytz -p python313Packages.tzdata -p python314Packages.arrow -p python314Packages.django -p python314Packages.faker -p python314Packages.hypothesis -p python314Packages.pandas -p python314Packages.protobuf -p python314Packages.pytz -p python314Packages.tzdata -s x86_64-linux -s aarch64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 16 packages
- `python313Packages.arrow`
- `python313Packages.django`
- `python313Packages.faker`
- `python313Packages.hypothesis`
- `python313Packages.pandas`
- `python313Packages.protobuf`
- `python313Packages.pytz`
- `python313Packages.tzdata`
- `python314Packages.arrow`
- `python314Packages.django`
- `python314Packages.faker`
- `python314Packages.hypothesis`
- `python314Packages.pandas`
- `python314Packages.protobuf`
- `python314Packages.pytz`
- `python314Packages.tzdata`

❔ → ❔ · 2 packages
- `python313Packages.pandas.tests.pytest`
- `python314Packages.pandas.tests.pytest`

### `aarch64-linux`

✅ → ✅ · 14 packages
- `python313Packages.arrow`
- `python313Packages.faker`
- `python313Packages.hypothesis`
- `python313Packages.pandas`
- `python313Packages.protobuf`
- `python313Packages.pytz`
- `python313Packages.tzdata`
- `python314Packages.arrow`
- `python314Packages.faker`
- `python314Packages.hypothesis`
- `python314Packages.pandas`
- `python314Packages.protobuf`
- `python314Packages.pytz`
- `python314Packages.tzdata`

❔ → ❔ · 4 packages
- `python313Packages.django`
- `python313Packages.pandas.tests.pytest`
- `python314Packages.django`
- `python314Packages.pandas.tests.pytest`
