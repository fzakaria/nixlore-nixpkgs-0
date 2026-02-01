From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.py-evm: disabled from 3.14
Date: Sun, 01 Feb 2026 19:01:11 +0000
Message-ID: <485961.rc2751822322@nixpkgs.nixlore.dev>
In-Reply-To: <485961.patch.78f7541d9207@nixpkgs.nixlore.dev>
References: <485961@nixpkgs.nixlore.dev> <485961.patch.78f7541d9207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485961#discussion_r2751822322
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-evm/default.nix b/pkgs/development/python-modules/py-evm/default.nix

```suggestion
disabled = pythonAtLeast "3.14";
```

Better to use `disabled` than `broken`. The former means `it's not built to work with...`, the latter means `there's a chance of fixing it`.
