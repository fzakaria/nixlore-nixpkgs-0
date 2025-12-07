From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flarum: run composer update
Date: Sun, 07 Dec 2025 19:35:22 +0000
Message-ID: <468603.c3623049819@nixpkgs.nixlore.dev>
In-Reply-To: <468603@nixpkgs.nixlore.dev>
References: <468603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468603#issuecomment-3623049819
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LeSuisse very strange: I just replaced `vendorHash` with `lib.fakeHash` and got the hash I put in this PR:
```
error: hash mismatch in fixed-output derivation '/nix/store/l1sv0lcprmshkqn20r0k36c4h3jpk3z0-flarum-composer-vendor-1.8.1.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-CpH36HPr8chNLflmZRzDzjyo0hiIxjPazUYHEGNlUgI=
```

I have a hunch: what platform are you on? I generated the lockfile on x86_64-linux.
