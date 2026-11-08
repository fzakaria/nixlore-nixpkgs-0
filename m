From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zookeeper_mt: restrict GCC warning flag to GCC
Date: Sun, 08 Nov 2026 15:53:52 +0000
Message-ID: <582076.c6723637001@nixpkgs.nixlore.dev>
In-Reply-To: <582076@nixpkgs.nixlore.dev>
References: <582076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582076#issuecomment-6723637001
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 4153738b5aadea7d360ce9f0340cd01295cfea20 → 9074dc3e69fe9029402a7a193170ce81e34f6850
```sh
npb -s aarch64-linux -s aarch64-darwin -s x86_64-linux --base 4153738b5aadea7d360ce9f0340cd01295cfea20 --head 2fa979f31fc99f727e6e00523bf5eac8bc375b75 --patch 2fa979f31fc99f727e6e00523bf5eac8bc375b75...9074dc3e69fe9029402a7a193170ce81e34f6850
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `aarch64-linux`

No changes.

### `aarch64-darwin`

🚫 → ❌ · 3 packages (2 unique)
- `haskellPackages.hzk`
- `perlPackages.NetZooKeeper` = `perl5Packages.NetZooKeeper`

🚫 → 🚫 · 3 packages
- `haskellPackages.distributed-process-zookeeper`
- `haskellPackages.persistent-zookeeper`
- `haskellPackages.pocket-dns`

❌ → ✅ · 1 package
- `zookeeper_mt`

### `x86_64-linux`

No changes.
