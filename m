From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: 1.3.1 -> 1.3.2
Date: Mon, 09 Feb 2026 10:28:46 +0000
Message-ID: <487644.c3870824435@nixpkgs.nixlore.dev>
In-Reply-To: <487644@nixpkgs.nixlore.dev>
References: <487644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487644#issuecomment-3870824435
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly, this PR succeeds with `nixpkgs-review`, but it fails when building a system using it:
```
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/r7b61wv3262f8bzly0s364x0w865ssvq-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
ln: failed to create symbolic link '/p': Permission denied
```
