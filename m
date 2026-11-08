From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nickel: fix build with system libs
Date: Sun, 08 Nov 2026 00:07:21 +0000
Message-ID: <584683.c6714838031@nixpkgs.nixlore.dev>
In-Reply-To: <584683@nixpkgs.nixlore.dev>
References: <584683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584683#issuecomment-6714838031
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 7dad2efb202ea684d3860327d1ec2f0e6b57c0f5 → 4bab073cc6c0669c8116767e90e7a493eb898086
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 7dad2efb202ea684d3860327d1ec2f0e6b57c0f5 --head e53e6271efbc7fab85e5b6b9d830e23b104f16eb --patch e53e6271efbc7fab85e5b6b9d830e23b104f16eb...4bab073cc6c0669c8116767e90e7a493eb898086
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

🚫 → ✅ · 1 package
- `nls`

❌ → ✅ · 2 packages
- `nickel.tests.build.nickelWithNix`
- `nickel`

### `aarch64-linux`

🚫 → ✅ · 1 package
- `nls`

❌ → ✅ · 2 packages
- `nickel.tests.build.nickelWithNix`
- `nickel`

### `aarch64-darwin`

🚫 → ✅ · 1 package
- `nls`

❌ → ✅ · 2 packages
- `nickel.tests.build.nickelWithNix`
- `nickel`
