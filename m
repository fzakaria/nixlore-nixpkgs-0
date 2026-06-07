From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peppercarrot-fonts: init at v1.0.0
Date: Sun, 07 Jun 2026 19:08:34 +0000
Message-ID: <464636.c4643719967@nixpkgs.nixlore.dev>
In-Reply-To: <464636@nixpkgs.nixlore.dev>
References: <464636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464636#issuecomment-4643719967
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this seems better. I checked with 

```fish
fd -t file . result -x basename | sort -u | xargs -n1 nix-locate
```
