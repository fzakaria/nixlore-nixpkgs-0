From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: 2.7.12 -> 2.8.0
Date: Thu, 22 Oct 2026 08:53:33 +0000
Message-ID: <577117.rc4346364768@nixpkgs.nixlore.dev>
In-Reply-To: <577117.patch.a3c381642667@nixpkgs.nixlore.dev>
References: <577117@nixpkgs.nixlore.dev> <577117.patch.a3c381642667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577117#discussion_r4346364768
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix

```suggestion
    (lib.cmakeBool "KPXC_FEATURE_UPDATES" false)
```

Most of the feature flags here have been renamed, please go through them.
https://github.com/keepassxreboot/keepassxc/blob/2.8.0/src/config-keepassx.h.in
