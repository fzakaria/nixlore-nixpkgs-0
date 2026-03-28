From: "PRESFIL" <PRESFIL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throne: 1.0.13 -> 1.1.2
Date: Sat, 28 Mar 2026 07:21:27 +0000
Message-ID: <489883.c4147514442@nixpkgs.nixlore.dev>
In-Reply-To: <489883@nixpkgs.nixlore.dev>
References: <489883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489883#issuecomment-4147514442
X-GitHub-Login: PRESFIL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also get build stuck...

I just cloned nixpkgs fork to run `nix-build ~/modules/system/throne/nixpkgs/ -A throne`,
left `vendorHash` empty, hoping that `nix` would show the real hash, and the build froze...

P.S.

```
buildPhase completed in 5 minutes 25 seconds
```

It not frozen.
