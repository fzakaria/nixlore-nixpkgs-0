From: "qboileau" <qboileau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melange: 0.41.1 -> 0.58.0
Date: Thu, 13 Aug 2026 14:42:24 +0000
Message-ID: <492110.c5281916651@nixpkgs.nixlore.dev>
In-Reply-To: <492110@nixpkgs.nixlore.dev>
References: <492110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492110#issuecomment-5281916651
X-GitHub-Login: qboileau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reviewed and tested locally with `nixpkgs-review pr 492110` on `x86_64-linux` (NixOS, sandboxed).

**Result**

```
1 package built:
  melange

1 package marked as broken and skipped:
  tests.config-nix-unit
```

`tests.config-nix-unit` is already marked broken on `master`, so it's unrelated to this change.

**Manual checks**

- `melange version` reports 0.58.0
- `melange --help` and `melange build --help` run fine
- Diff look ok to me. 

@developer-guy if it's good for you too could you merge it ? If you need something from me let me know.
