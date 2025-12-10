From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-admin: 1.6.1 -> 2.0.2
Date: Wed, 10 Dec 2025 21:43:49 +0000
Message-ID: <469660.rc2608310792@nixpkgs.nixlore.dev>
In-Reply-To: <469660.patch.86bac5c9b6bd@nixpkgs.nixlore.dev>
References: <469660@nixpkgs.nixlore.dev> <469660.patch.86bac5c9b6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469660#discussion_r2608310792
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-admin/default.nix b/pkgs/development/python-modules/flask-admin/default.nix

```suggestion
    sqlalchemy-with-utils = optional-dependencies.sqlalchemy ++ [
```

Same for the rest, or use lib.flatten
