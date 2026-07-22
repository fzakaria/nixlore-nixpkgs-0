From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.156.0 -> 1.157.1
Date: Wed, 22 Jul 2026 20:34:37 +0000
Message-ID: <544480.c5051197896@nixpkgs.nixlore.dev>
In-Reply-To: <544480@nixpkgs.nixlore.dev>
References: <544480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544480#issuecomment-5051197896
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/3c9d37de0eed98ece06a0c6fa03ac852a38d1b13) · d117059d27fa3c8ef31193979c8995fc1ebc5dac → 8eedae6f9ccd6e22a35bcb759e5c31b78c59c184

Expand this for a reproducible command.
```sh
npb --base d117059d27fa3c8ef31193979c8995fc1ebc5dac --head d8e96389e11dc45317bd0320ea9dcc0223c3ddbe --patch d8e96389e11dc45317bd0320ea9dcc0223c3ddbe...8eedae6f9ccd6e22a35bcb759e5c31b78c59c184 --no-tests -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 9 packages
- `matrix-synapse-plugins.matrix-synapse-ldap3`
- `matrix-synapse-plugins.matrix-synapse-mjolnir-antispam`
- `matrix-synapse-plugins.matrix-synapse-s3-storage-provider`
- `matrix-synapse-plugins.matrix-synapse-shared-secret-auth`
- `matrix-synapse-plugins.synapse-http-antispam`
- `matrix-synapse-unwrapped`
- `matrix-synapse`
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

### `aarch64-linux`

✅ → ✅ · 9 packages
- `matrix-synapse-plugins.matrix-synapse-ldap3`
- `matrix-synapse-plugins.matrix-synapse-mjolnir-antispam`
- `matrix-synapse-plugins.matrix-synapse-s3-storage-provider`
- `matrix-synapse-plugins.matrix-synapse-shared-secret-auth`
- `matrix-synapse-plugins.synapse-http-antispam`
- `matrix-synapse-unwrapped`
- `matrix-synapse`
- `nixos-install-tools`
- `tests.nixos-functions.nixos-test`

### `aarch64-darwin`

No changes.
