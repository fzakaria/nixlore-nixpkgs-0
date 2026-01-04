From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: allow "runtime" as a valid value for dhcpServerConfig.PersistLeases
Date: Sun, 04 Jan 2026 22:05:30 +0000
Message-ID: <469143.c3708467068@nixpkgs.nixlore.dev>
In-Reply-To: <469143@nixpkgs.nixlore.dev>
References: <469143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469143#issuecomment-3708467068
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       error: expected a list but found a function: «lambda assertValueOneOf @ /nix/store/8bnsc50aj0zxg4ixrkkybf7l6by2fgqx-nixpkgs/nixos/lib/systemd-lib.nix:188:19»
       at /nix/store/8bnsc50aj0zxg4ixrkkybf7l6by2fgqx-nixpkgs/nixos/modules/system/boot/networkd.nix:1284:10:
         1283|         (assertValueOneOf "BindToInterface" boolValues)
         1284|         (assertValueOneOf "PersistLeases" boolValues ++ [ "runtime" ])
             |          ^
         1285|       ];
```

nobody out of three people involved in this PR even _tried_ to eval this?
