From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtksourceview: drop unversioned alias
Date: Thu, 10 Sep 2026 23:50:43 +0000
Message-ID: <559987.c5627086217@nixpkgs.nixlore.dev>
In-Reply-To: <559987@nixpkgs.nixlore.dev>
References: <559987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559987#issuecomment-5627086217
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No breakage:

No breakage:

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · 7de9926b004901f172e4fc5a1ea72da556267c3b → df071433bbbfbfe842e8573da2e5c5a60ec3dd7b

Expand this for a reproducible command.
```sh
npb --base 7de9926b004901f172e4fc5a1ea72da556267c3b --head dff6994123e257ec9901c271bc2b52e64d7c8f05 --patch dff6994123e257ec9901c271bc2b52e64d7c8f05...df071433bbbfbfe842e8573da2e5c5a60ec3dd7b -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ➖ · 2 packages
- `gtksourceview.tests.pkg-config`
- `gtksourceview`

### `aarch64-linux`

✅ → ➖ · 2 packages
- `gtksourceview.tests.pkg-config`
- `gtksourceview`

### `aarch64-darwin`

✅ → ➖ · 2 packages
- `gtksourceview.tests.pkg-config`
- `gtksourceview`
