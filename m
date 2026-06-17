From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xquartz: Fix (nontrusted) X forwarding and crashloop
Date: Wed, 17 Jun 2026 06:00:55 +0000
Message-ID: <532397.rc3425910475@nixpkgs.nixlore.dev>
In-Reply-To: <532397.patch.e53453bc1bb2@nixpkgs.nixlore.dev>
References: <532397@nixpkgs.nixlore.dev> <532397.patch.e53453bc1bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532397#discussion_r3425910475
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix

```suggestion
      --replace-fail 'defaultserver=${xorg-server}/bin/X' "defaultserver=$out/bin/Xquartz" \
```
