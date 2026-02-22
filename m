From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging-next] python3Packages.cmd2: 3.1.0 -> 3.2.1; python3Packages.rich: 14.2.0 -> 14.3.3
Date: Sun, 22 Feb 2026 15:51:38 +0000
Message-ID: <492830.rc2838158918@nixpkgs.nixlore.dev>
In-Reply-To: <492830.patch.73688f666f7a@nixpkgs.nixlore.dev>
References: <492830@nixpkgs.nixlore.dev> <492830.patch.73688f666f7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492830#discussion_r2838158918
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmd2/default.nix b/pkgs/development/python-modules/cmd2/default.nix
> @@ -12,16 +12,21 @@
>    rich-argparse,
>    setuptools-scm,
>    wcwidth,
> +  python,

```suggestion
  isPy313,
```
