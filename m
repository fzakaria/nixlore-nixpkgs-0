From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg_25_experimental: init at 2.5.24
Date: Fri, 19 Jun 2026 21:21:57 +0000
Message-ID: <515601.rc3444601815@nixpkgs.nixlore.dev>
In-Reply-To: <515601.patch.ec6a1ac48b67@nixpkgs.nixlore.dev>
References: <515601@nixpkgs.nixlore.dev> <515601.patch.ec6a1ac48b67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515601#discussion_r3444601815
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnupg_25_experimental/package.nix b/pkgs/by-name/gn/gnupg_25_experimental/package.nix

```suggestion
    url = "mirror://gnupg/gnupg/gnupg-${finalAttrs.version}.tar.bz2";
```
