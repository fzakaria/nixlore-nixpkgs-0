From: "gravndal" <gravndal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: enable and default to channel release's dbPath
Date: Tue, 21 Apr 2026 14:29:40 +0000
Message-ID: <489532.c4289338280@nixpkgs.nixlore.dev>
In-Reply-To: <489532@nixpkgs.nixlore.dev>
References: <489532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489532#issuecomment-4289338280
X-GitHub-Login: gravndal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes eval failure:

```
       error: The option `programs.command-not-found.enable' has conflicting definition values:
       - In `/nix/store/bxi67sbs0rkjzzv3xpj3p76iw5nfnl69-source/nixos/modules/programs/command-not-found/command-not-found.nix': false
       - In `/nix/store/bxi67sbs0rkjzzv3xpj3p76iw5nfnl69-source/nixos/modules/programs/command-not-found/command-not-found.nix': true
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```

Fix in: https://github.com/NixOS/nixpkgs/pull/512102
