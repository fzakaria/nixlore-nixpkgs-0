From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mender-artifact: init at 4.2.0
Date: Sun, 15 Feb 2026 16:16:18 +0000
Message-ID: <482741.rc2809662022@nixpkgs.nixlore.dev>
In-Reply-To: <482741.rc2807331860@nixpkgs.nixlore.dev>
References: <482741@nixpkgs.nixlore.dev> <482741.rc2807331860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482741#discussion_r2809662022
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mender-artifact/package.nix b/pkgs/by-name/me/mender-artifact/package.nix

You can also use `nix-prefetch-git` like this (if you have it installed): 
```shell
❯ nix-prefetch-git https://github.com/mendersoftware/mender-artifact --rev 4.3.0
```
