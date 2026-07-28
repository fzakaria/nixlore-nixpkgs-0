From: "attoknot" <attoknot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninjabrain-bot: init at 1.5.2
Date: Tue, 28 Jul 2026 01:17:16 +0000
Message-ID: <531299.c5098745454@nixpkgs.nixlore.dev>
In-Reply-To: <531299@nixpkgs.nixlore.dev>
References: <531299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531299#issuecomment-5098745454
X-GitHub-Login: attoknot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fetching the maven deps is failing:

```
error: hash mismatch in fixed-output derivation '/nix/store/fg9livgijdxxgcxcwv1nij4n2rhj01by-maven-deps-ninjabrain-bot-1.5.2.drv':
         specified: sha256-EZqijVMLPsZJUZA6pLL1Z5HqSeXSFo82XYRIazVweYw=
            got:    sha256-k/bhq3TyiG+PvUogBeFGpgx+vBFdkEge6UnmnVPUjjg=
```

On Hydra too: https://hydra.nixos.org/build/339135702
