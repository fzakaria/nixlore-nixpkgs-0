From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] etcd*: update
Date: Sun, 26 Jul 2026 12:06:39 +0000
Message-ID: <545040.c5083393278@nixpkgs.nixlore.dev>
In-Reply-To: <545040@nixpkgs.nixlore.dev>
References: <545040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545040#issuecomment-5083393278
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/69cd9a39fc635def51e8ab438d146086b45fc2a6) · 897981fe692a325b05017b1d4f4ad95691b20dfe → a94cc7f6b43d6bff11665a9cbc14436e9c4b8c0f

Expand this for a reproducible command.
```sh
npb --base 897981fe692a325b05017b1d4f4ad95691b20dfe --head ff24c6076613ca99b41b3d7fb33daa6f30aefc9d --patch ff24c6076613ca99b41b3d7fb33daa6f30aefc9d...a94cc7f6b43d6bff11665a9cbc14436e9c4b8c0f -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 9 packages (6 unique)
- `etcd.tests.multi-node` = `etcd_3_6.tests.multi-node`
- `etcd.tests.single-node` = `etcd_3_6.tests.single-node`
- `etcd_3_5.tests.multi-node`
- `etcd_3_5.tests.single-node`
- `etcd_3_5`
- `etcd` = `etcd_3_6`

### `aarch64-linux`

✅ → ✅ · 9 packages (6 unique)
- `etcd.tests.multi-node` = `etcd_3_6.tests.multi-node`
- `etcd.tests.single-node` = `etcd_3_6.tests.single-node`
- `etcd_3_5.tests.multi-node`
- `etcd_3_5.tests.single-node`
- `etcd_3_5`
- `etcd` = `etcd_3_6`

### `aarch64-darwin`

✅ → ✅ · 3 packages (2 unique)
- `etcd_3_5`
- `etcd` = `etcd_3_6`
