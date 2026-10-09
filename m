From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lance-namespace: fix passthru test
Date: Fri, 09 Oct 2026 13:47:44 +0000
Message-ID: <572117.c6082219674@nixpkgs.nixlore.dev>
In-Reply-To: <572117@nixpkgs.nixlore.dev>
References: <572117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572117#issuecomment-6082219674
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test currently fails because `python3Packages.opendal` is broken, but at least we now know that!

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 39ad350a0602fa0a58a544344e3e9187526ea45c → f2bee2fd57a6893cf5f1043f027f661df1367359

Expand this for a reproducible command.
```sh
npb --base 39ad350a0602fa0a58a544344e3e9187526ea45c --head f2bee2fd57a6893cf5f1043f027f661df1367359 -p python313Packages.lance-namespace -p python314Packages.lance-namespace -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

➖ → 🚫 · 2 packages
- `python313Packages.lance-namespace.tests.pytest`
- `python314Packages.lance-namespace.tests.pytest`

✅ → ✅ · 2 packages
- `python313Packages.lance-namespace`
- `python314Packages.lance-namespace`
