From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pingouin: init at 0.6.1
Date: Mon, 22 Jun 2026 21:10:41 +0000
Message-ID: <528779.rc3455466198@nixpkgs.nixlore.dev>
In-Reply-To: <528779.patch.45873f101e90@nixpkgs.nixlore.dev>
References: <528779@nixpkgs.nixlore.dev> <528779.patch.45873f101e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528779#discussion_r3455466198
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas-flavor/default.nix b/pkgs/development/python-modules/pandas-flavor/default.nix

Should be cheaper in terms of rebuilds in case the real `pytest-cov` changes:

```suggestion
    pytest-cov-stub
```
