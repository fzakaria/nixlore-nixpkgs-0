From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wifitui: 0.8.0 -> 0.10.0
Date: Sun, 04 Jan 2026 18:56:03 +0000
Message-ID: <476924.r3625130522@nixpkgs.nixlore.dev>
In-Reply-To: <476924@nixpkgs.nixlore.dev>
References: <476924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476924#pullrequestreview-3625130522
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, tested with:


```shell
$ nix-shell -I nixpkgs=https://github.com/r-ryantm/nixpkgs/archive/81fc4410e4cc9f8f30a3588c0d5a6719377be1f3.tar.gz -p wifitui
[nix-shell:~]$ wifitui --version
0.10.0

[nix-shell:~]$ wifitui
```

Reviewed-by: shazow <shazow@users.noreply.github.com>
