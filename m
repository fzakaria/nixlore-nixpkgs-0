From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tdarr: add missing options, fix major propagation bug
Date: Mon, 06 Apr 2026 14:07:01 +0000
Message-ID: <506201.c4192679144@nixpkgs.nixlore.dev>
In-Reply-To: <506201@nixpkgs.nixlore.dev>
References: <506201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506201#issuecomment-4192679144
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried it and got:
```log
       … while evaluating definitions from `/nix/store/2y15r3ms3rg5fhbydqcnrx1dp3yps6an-node.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: opening file '/nix/store/apply-node-db-config.sh': No such file or directory
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-out-link' returned non-zero exit status 1.
```
