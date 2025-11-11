From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastmail-desktop: 1.0.4 -> 1.0.5
Date: Tue, 11 Nov 2025 00:56:48 +0000
Message-ID: <460256.r3445767004@nixpkgs.nixlore.dev>
In-Reply-To: <460256@nixpkgs.nixlore.dev>
References: <460256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460256#pullrequestreview-3445767004
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Oh my bad, I messed up with the darwin update script:
```
error: hash mismatch in fixed-output derivation '/nix/store/9whql3m42kii5hj6b4rsn6smb31sxbgp-source.drv':
         specified: sha512-DoBG2pY8a1BjNby0/PFAmRnEdMzX3n/JNlGW1/uHvi8lmzDMfEK5F0RAE4bNW08TPnaomjQOMRnqcas/9SecuA==
            got:    sha512-gFJJRUBqlUHJZoMyJZ3QUwdTsJkGAhDKpHNU/P0u6wM+G7msNmhzgubXCkz4z1riOC0tThBPFEgrQmY29ywFzA==
```

I'll open a PR to fix it, do not merge.
