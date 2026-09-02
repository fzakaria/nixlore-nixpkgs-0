From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: 4.6.6 -> 4.6.7
Date: Wed, 02 Sep 2026 05:16:49 +0000
Message-ID: <558824.c5504766851@nixpkgs.nixlore.dev>
In-Reply-To: <558824@nixpkgs.nixlore.dev>
References: <558824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558824#issuecomment-5504766851
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Details on build failure:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/s58ckzbqdng9dvycdz4n7kh74ms2v66q-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/w9slvr67xvda3d9aamdpxn7f0nry31h7-CVE-2026-66066.patch
patching file Gemfile.lock
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
8 out of 8 hunks ignored -- saving rejects to file Gemfile.lock.rej
```
