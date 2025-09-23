From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: use full grep path
Date: Tue, 23 Sep 2025 12:15:54 +0000
Message-ID: <443167.r3257705206@nixpkgs.nixlore.dev>
In-Reply-To: <443167@nixpkgs.nixlore.dev>
References: <443167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443167#pullrequestreview-3257705206
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks!

The diff looks good, but one nitpick: as per https://github.com/NixOS/nixpkgs/blob/master/nixos/README.md#commit-conventions the commit summary should use `nixos/crowdsec:` instead of `crowdsec module:`, e.g.

```
nixos/crowdsec: explicitly use nix's grep
```
