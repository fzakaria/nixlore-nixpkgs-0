From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] pgsql-tools: use cacert bundle instead of vendored CA file
Date: Sat, 31 Oct 2026 02:47:55 +0000
Message-ID: <581232.c6537998677@nixpkgs.nixlore.dev>
In-Reply-To: <581232@nixpkgs.nixlore.dev>
References: <581232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581232#issuecomment-6537998677
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · fa1373130d5a21c040a47c5dbe1913d59ed91808 → da7cb062506c0d3be856171ec4b038e3b73d7049

Expand this for a reproducible command.
```sh
npb --base fa1373130d5a21c040a47c5dbe1913d59ed91808 --head fa1373130d5a21c040a47c5dbe1913d59ed91808 --patch fa1373130d5a21c040a47c5dbe1913d59ed91808...da7cb062506c0d3be856171ec4b038e3b73d7049 -s x86_64-linux -s aarch64-linux -s aarch64-darwin -s x86_64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 1 package
- `pgsql-tools`

### `aarch64-linux`

✅ → ✅ · 1 package
- `pgsql-tools`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `pgsql-tools`

### `x86_64-darwin`

No changes.
