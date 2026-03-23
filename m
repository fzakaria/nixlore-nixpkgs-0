From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.disnake: fix build
Date: Mon, 23 Mar 2026 19:32:49 +0000
Message-ID: <502421.rc2977146627@nixpkgs.nixlore.dev>
In-Reply-To: <502421.patch.47cde419adf2@nixpkgs.nixlore.dev>
References: <502421@nixpkgs.nixlore.dev> <502421.patch.47cde419adf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502421#discussion_r2977146627
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/disnake/default.nix b/pkgs/development/python-modules/disnake/default.nix

```suggestion
  nativeCheckInputs = [
    pytestCheckHook
    pytest-asyncio
    looptime
  ];
```

Technically outside the scope of this PR, but it would be cool if we ran tests :)
