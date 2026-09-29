From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixosTests.syncthing*: miscellaneous tidying
Date: Tue, 29 Sep 2026 12:45:23 +0000
Message-ID: <568245.c5890577442@nixpkgs.nixlore.dev>
In-Reply-To: <568245@nixpkgs.nixlore.dev>
References: <568245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568245#issuecomment-5890577442
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · f45c6f04c2f013f004bf94e284e95d72898d9393 → d09e20a5c8aac463e385b2deacef10cb039cc71c

Expand this for a reproducible command.
```sh
npb --base f45c6f04c2f013f004bf94e284e95d72898d9393 --head d09e20a5c8aac463e385b2deacef10cb039cc71c -p nixosTests.syncthing -p nixosTests.syncthing-defaults -p nixosTests.syncthing-folders -p nixosTests.syncthing-guiPassword -p nixosTests.syncthing-guiPasswordFile -p nixosTests.syncthing-init -p nixosTests.syncthing-many-devices -p nixosTests.syncthing-no-settings -p nixosTests.syncthing-relay -p syncthing -s x86_64-linux
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 17 packages (10 unique)
- `nixosTests.syncthing-defaults`
- `nixosTests.syncthing-folders` = `syncthing.tests.syncthing-folders`
- `nixosTests.syncthing-guiPasswordFile` = `syncthing.tests.syncthing-guiPasswordFile`
- `nixosTests.syncthing-guiPassword` = `syncthing.tests.syncthing-guiPassword`
- `nixosTests.syncthing-init` = `syncthing.tests.syncthing-init`
- `nixosTests.syncthing-many-devices`
- `nixosTests.syncthing-no-settings` = `syncthing.tests.syncthing-no-settings`
- `nixosTests.syncthing-relay` = `syncthing.tests.syncthing-relay`
- `nixosTests.syncthing` = `syncthing.tests.syncthing`
- `syncthing`

➖ → ✅ · 2 packages
- `syncthing.tests.syncthing-defaults`
- `syncthing.tests.syncthing-many-devices`
