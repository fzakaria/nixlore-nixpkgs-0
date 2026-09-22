From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go_1_{26,27}: stop misusing build script environment variables
Date: Tue, 22 Sep 2026 01:01:29 +0000
Message-ID: <565635.rc4067675388@nixpkgs.nixlore.dev>
In-Reply-To: <565635.patch.fee211b582c3@nixpkgs.nixlore.dev>
References: <565635@nixpkgs.nixlore.dev> <565635.patch.fee211b582c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565635#discussion_r4067675388
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix

```suggestion
    if isCross then
```
[minor] if we change the `isCross` conditional to be dependent on `hostPlatform` as i commented above, i think this can also be replaced.
