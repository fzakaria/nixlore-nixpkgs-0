From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.syncthing-folders: avoid IFD
Date: Mon, 28 Sep 2026 10:09:08 +0000
Message-ID: <505674.c5867847290@nixpkgs.nixlore.dev>
In-Reply-To: <505674@nixpkgs.nixlore.dev>
References: <505674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505674#issuecomment-5867847290
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 4975466d324710c576dc11ad614684e6bd8cad8e → 0db3be3aca444a5c29a5b635d8b60eeb0e773d32

Expand this for a reproducible command.
```sh
npb --base 4975466d324710c576dc11ad614684e6bd8cad8e --head 0db3be3aca444a5c29a5b635d8b60eeb0e773d32 -p nixosTests.syncthing -p nixosTests.syncthing-defaults -p nixosTests.syncthing-folders -p nixosTests.syncthing-guiPassword -p nixosTests.syncthing-guiPasswordFile -p nixosTests.syncthing-init -p nixosTests.syncthing-many-devices -p nixosTests.syncthing-no-settings -p nixosTests.syncthing-relay -p syncthing -s x86_64-linux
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
