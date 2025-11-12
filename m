From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-vault: 7.6.5 -> 7.7.9
Date: Wed, 12 Nov 2025 23:51:17 +0000
Message-ID: <460804.c3524389815@nixpkgs.nixlore.dev>
In-Reply-To: <460804@nixpkgs.nixlore.dev>
References: <460804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460804#issuecomment-3524389815
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's also an issue with (likely) the case sensitivity:
```
Running phase: installPhase
error: hash mismatch in fixed-output derivation '/nix/store/v2297122445d9gizs16hrmvlhy17zgjy-aws-vault-7.7.9-go-modules.drv':
         specified: sha256-on9cydloRM2lWHNiMXbImU8K1OYytsVJ5fJtIwaqiUk=
            got:    sha256-mbtjzRDWOiI+lV/eFMFdffN/6hKpF5DlBfvCUSfUOV4=
```
I'll have a look later. Looks like we need a few fixes.
