From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mkdocs-simple-blog: fix build
Date: Sun, 22 Mar 2026 11:50:51 +0000
Message-ID: <501425.rc2971430260@nixpkgs.nixlore.dev>
In-Reply-To: <501425.patch.1258e5916dfb@nixpkgs.nixlore.dev>
References: <501425@nixpkgs.nixlore.dev> <501425.patch.1258e5916dfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501425#discussion_r2971430260
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix

```suggestion
  nativeCheckInputs = [
    pytestCheckHook
    pytest-cov-stub
  ];
```

Unrelated to this change, but it would be cool if we ran tests. :)
