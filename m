From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vault: 1.20.3 -> 1.20.4
Date: Wed, 08 Oct 2025 07:52:24 +0000
Message-ID: <448978.r3313462777@nixpkgs.nixlore.dev>
In-Reply-To: <448978@nixpkgs.nixlore.dev>
References: <448978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448978#pullrequestreview-3313462777
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The change looks fine, I confirmed the build locally on Linux x86_64.

The `vault-postgresql` test fails but that's not related to this change:

```
       error: The option `nodes.machine.systemd.services.vault.unitConfig.StartLimitBurst' has conflicting definition values:
       - In `/home/tgerbet/Workspace/nixpkgs/nixos/modules/system/boot/systemd.nix': "3"
       - In `/home/tgerbet/Workspace/nixpkgs/nixos/tests/vault-postgresql.nix': 600
       Use `lib.mkForce value` or `lib.mkDefault value` to change the priority on any of these definitions.
```

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
