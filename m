From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.nftables: fix version & modernize
Date: Sat, 12 Sep 2026 17:14:42 +0000
Message-ID: <545846.c5647433098@nixpkgs.nixlore.dev>
In-Reply-To: <545846@nixpkgs.nixlore.dev>
References: <545846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545846#issuecomment-5647433098
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.0) · a8b0001afdecaf33d7f55f3f6d89c734f0e9422c → ca41c4bad173fd7bce434435b77551fb77946be3

Expand this for a reproducible command.
```sh
npb --base a8b0001afdecaf33d7f55f3f6d89c734f0e9422c --head 6868fdfa841fc69d283b32afad8d4f5d8f742db9 --patch 6868fdfa841fc69d283b32afad8d4f5d8f742dn
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 8 packages (6 unique)
- `firewalld-gui`
- `firewalld.tests.firewall-firewalld` = `firewalld-gui.tests.firewall-firewalld`
- `firewalld.tests.firewalld` = `firewalld-gui.tests.firewalld`
- `firewalld`
- `python313Packages.nftables`
- `python314Packages.nftables`

### `aarch64-linux`

✅ → ✅ · 8 packages (6 unique)
- `firewalld-gui`
- `firewalld.tests.firewall-firewalld` = `firewalld-gui.tests.firewall-firewalld`
- `firewalld.tests.firewalld` = `firewalld-gui.tests.firewalld`
- `firewalld`
- `python313Packages.nftables`
- `python314Packages.nftables`

### `aarch64-darwin`

No changes.

### `x86_64-darwin`

No changes.
