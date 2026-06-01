From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update package.nix
Date: Mon, 01 Jun 2026 01:20:53 +0000
Message-ID: <525868.rc3331255038@nixpkgs.nixlore.dev>
In-Reply-To: <525868.patch.9b5ada624912@nixpkgs.nixlore.dev>
References: <525868@nixpkgs.nixlore.dev> <525868.patch.9b5ada624912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525868#discussion_r3331255038
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dethrace/package.nix b/pkgs/by-name/de/dethrace/package.nix

```suggestion
    hash = "sha256-SGQGErlmsJEhjdvZa2YPJWwNFuZR4RL81W7meilw8t0=";
```

You have edited the package version, but you must also edit the hash.
Any sources pulled into a package, that are not from within nixpkgs already (E.g the source code of the package), must have a hash.
Since you have modified the revision of the source code that is pulled in, you mush also update that hash.

Here is the latest for `v0.10.1`
