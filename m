From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: switch location of rules to be removed to `/run`
Date: Mon, 17 Aug 2026 11:46:25 +0000
Message-ID: <551381.c5315604491@nixpkgs.nixlore.dev>
In-Reply-To: <551381@nixpkgs.nixlore.dev>
References: <551381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551381#issuecomment-5315604491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just applied this on a running machine and it failed like:

```
Aug 17 13:45:54 krypton 0nprl41bw3bz9c77ldiizlfxkp702hsc-nftables-ensure-deletions[2008630]: touch: cannot touch '/run/nftables/deletions.nft': No such file or directory
```
