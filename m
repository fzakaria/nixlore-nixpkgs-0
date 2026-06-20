From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbox: 4.5.9 -> 4.6.4
Date: Sat, 20 Jun 2026 01:14:34 +0000
Message-ID: <531511.rc3445142253@nixpkgs.nixlore.dev>
In-Reply-To: <531511.patch.c88a04982425@nixpkgs.nixlore.dev>
References: <531511@nixpkgs.nixlore.dev> <531511.patch.c88a04982425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531511#discussion_r3445142253
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netbox_4_5/package.nix b/pkgs/by-name/ne/netbox_4_5/package.nix

```suggestion
    packageOverrides = _final: prev: { django = prev.django_6; };
```
