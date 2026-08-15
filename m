From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stackblaster: init
Date: Sat, 15 Aug 2026 03:02:22 +0000
Message-ID: <552853.rc3788328814@nixpkgs.nixlore.dev>
In-Reply-To: <552853.patch.9c01702d050e@nixpkgs.nixlore.dev>
References: <552853@nixpkgs.nixlore.dev> <552853.patch.9c01702d050e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552853#discussion_r3788328814
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stackblaster/package.nix b/pkgs/by-name/st/stackblaster/package.nix

```suggestion
  meta = {
    description = "Graphite-flavored CLI for GitHub stacked PRs";
    homepage = "https://github.com/fjij/stackblaster";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "stackblaster";
  };
```
We don't need all of `lib` here- just a couple of very specific parts.  Also, we don't usually add unmaintained packages, although you are free to [add yourself as a maintainer](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer).
