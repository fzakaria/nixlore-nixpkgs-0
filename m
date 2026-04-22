From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/programs/command-not-found: fix eval
Date: Wed, 22 Apr 2026 21:13:54 +0000
Message-ID: <512102.c4300009099@nixpkgs.nixlore.dev>
In-Reply-To: <512102@nixpkgs.nixlore.dev>
References: <512102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512102#issuecomment-4300009099
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now seems to be conflicting with the minimal profile:

```
       error: The option `programs.command-not-found.enable' has conflicting definition values:
       - In `/nix/store/cz1vdp49f1jzc817xzbjl2n0zk6llakr-nixos-unstable-patched/nixos/modules/profiles/minimal.nix': false
       - In `/nix/store/cz1vdp49f1jzc817xzbjl2n0zk6llakr-nixos-unstable-patched/nixos/modules/programs/command-not-found/command-not-found.nix': true
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```
