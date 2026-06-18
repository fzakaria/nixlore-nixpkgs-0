From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: fix plugin search path
Date: Thu, 18 Jun 2026 09:13:12 +0000
Message-ID: <532936.c4740148190@nixpkgs.nixlore.dev>
In-Reply-To: <532936@nixpkgs.nixlore.dev>
References: <532936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532936#issuecomment-4740148190
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI is broken
```
error: hash mismatch importing path '/nix/store/bl7rmhhsy7vjb9qm3jfwgqpv3cn7wfb1-openssl-3.6.2';
         specified: sha256:0nagwij5x8yi54380yw53xy1ksn9jclp98lxmizbqq6hgngqp553
         got:       sha256:1fypgxjwksn6kh2ig4fmaskfnflicjq60zf5il2s9nxblhkkvnww
error: path '/nix/store/bl7rmhhsy7vjb9qm3jfwgqpv3cn7wfb1-openssl-3.6.2' is required, but there is no substituter that can build it
error: some references of path '/nix/store/1l1z8rijqrx212nmb5sg5i8qd0xlnvzv-aws-c-auth-0.9.1' could not be realised
error: some references of path '/nix/store/2ng3ispf6dv39z2c8zx59x501admnhp7-libgit2-1.9.4-lib' could not be realised
error: some references of path '/nix/store/481q36wnk0awcbfhaqz44579bqm60hfk-nix-util-2.34.7' could not be realised
error: some references of path '/nix/store/6qk7ai1w44gvxcmy1788nwd645im5yph-nix-2.34.7' could not be realised
error: some references of path '/nix/store/sdkw9bldrvr3ka9sr2yaz0mpdhbc4p38-nix-2.34.7' could not be realised
error: some substitutes for the outputs of derivation '/nix/store/pazj44al4mxdab3hi9y2j2c3klg054nm-nix-2.34.7.drv' failed (usually happens due to networking issues); try '--fallback' to build derivation from source
error: Cannot build '/nix/store/75prz4fmicds1fa2x725prkp5dnd4nnb-attrpaths-superset.json.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/dj5f2f38idpamis5jr4aqlz6baryrm68-attrpaths-superset.json
error: Cannot build '/nix/store/mnkq3225kz7841v5qzyf6hzdxf3vly6q-nixpkgs-eval-x86_64-linux.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/c5lqfc5n9qcwdr4cqq3b6v60siw3navw-nixpkgs-eval-x86_64-linux
error: Build failed due to failed dependency
```
