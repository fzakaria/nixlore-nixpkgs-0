From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anubis: 1.27.0 -> 1.28.1
Date: Sat, 10 Oct 2026 17:28:23 +0000
Message-ID: <572314.r5480110509@nixpkgs.nixlore.dev>
In-Reply-To: <572314@nixpkgs.nixlore.dev>
References: <572314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572314#pullrequestreview-5480110509
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm getting a weird error when building locally:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/h4rjnwyvkjpivg6zmab5ncrhia4mdqji-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive 
do not know how to unpack source archive
```
This is during the build of `/nix/store/pwrwscrlmalbmk8ar4wchpvkyq1y7w15-anubis-1.28.1-go-modules.drv`, so there seems to be some confusion between the go dependencies and the rust dependencies?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 572314`
Commit: `486a7c622407b03905c9b6524daa9cd87bdd82ae`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- anubis
