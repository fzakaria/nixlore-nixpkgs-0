From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.twitch-chat: 0-unstable-2026-06-13 -> 0-unstable-2026-07-02
Date: Thu, 16 Jul 2026 00:55:23 +0000
Message-ID: <540532.c4986864832@nixpkgs.nixlore.dev>
In-Reply-To: <540532@nixpkgs.nixlore.dev>
References: <540532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540532#issuecomment-4986864832
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
$ nix eval -f default.nix mpvScripts.twitch-chat.meta.maintainers --json | jq .[].github
"trueNAHO"
```

cc @nixos/nixpkgs-ci, it seems the merge bot gets confused on package maintainership
