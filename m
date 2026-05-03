From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lubelogger: 1.6.1 -> 1.6.4
Date: Sun, 03 May 2026 22:50:48 +0000
Message-ID: <516049.rc3178892794@nixpkgs.nixlore.dev>
In-Reply-To: <516049.patch.c353924813cf@nixpkgs.nixlore.dev>
References: <516049@nixpkgs.nixlore.dev> <516049.patch.c353924813cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516049#discussion_r3178892794
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lubelogger/package.nix b/pkgs/by-name/lu/lubelogger/package.nix

Per https://github.com/hargata/lubelog/commit/dbdd16ab89fe61522a1c4dc2959ccb142c011db3, the second paragraph can be removed. (Also, if this wasn't the case, the package would have needed to be marked `lib.licenses.unfree` : software with commercial use restrictions is not considered "free software".)

```suggestion
```
