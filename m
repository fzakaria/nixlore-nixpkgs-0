From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-firmware: add parallel to allow use of '-j' flag
Date: Wed, 24 Dec 2025 03:22:19 +0000
Message-ID: <470747.rc2644697638@nixpkgs.nixlore.dev>
In-Reply-To: <470747.patch.c7da37f0bb83@nixpkgs.nixlore.dev>
References: <470747@nixpkgs.nixlore.dev> <470747.patch.c7da37f0bb83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470747#discussion_r2644697638
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-firmware/package.nix b/pkgs/by-name/li/linux-firmware/package.nix

```suggestion
  makeFlags = [ "DESTDIR=$(out)" ];
  enableParallelBuilding = true;
```
