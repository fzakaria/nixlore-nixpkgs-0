From: "dtvillafana" <dtvillafana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Thu, 29 Oct 2026 17:15:07 +0000
Message-ID: <551532.c6503447795@nixpkgs.nixlore.dev>
In-Reply-To: <551532@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#issuecomment-6503447795
X-GitHub-Login: dtvillafana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551532`
Commit: `7b0ba2296cecf9c1c21d89a191f4454e0d13b347`

---
### `x86_64-linux`

  ⏩ 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  ❌ 6 packages failed to build:

- python314Packages.proton-vpn-daemon
- python314Packages.proton-vpn-api-core
- proton-vpn-cli
- python313Packages.proton-vpn-api-core
- python313Packages.proton-vpn-daemon
- proton-vpn

### Blocking dependency failure

The builds were blocked by `dnspython-2.9.0` (both Python 3.13 and 3.14), which failed during wheel building with:
```text
ERROR Unmet dependencies:
  uv_build<0.13.0,>=0.9.21
    wanted: <0.13.0,>=0.9.21
    found: 0.13.4
```
The six reported packages failed transitively; this run did not establish a failure in the Proton VPN changes themselves. NixOS VM tests were not run.
