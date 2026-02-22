From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging-next] python3Packages.cmd2: 3.1.0 -> 3.2.1; python3Packages.rich: 14.2.0 -> 14.3.3
Date: Sun, 22 Feb 2026 17:19:01 +0000
Message-ID: <492830.rc2838280399@nixpkgs.nixlore.dev>
In-Reply-To: <492830.rc2838158918@nixpkgs.nixlore.dev>
References: <492830@nixpkgs.nixlore.dev> <492830.rc2838158918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492830#discussion_r2838280399
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmd2/default.nix b/pkgs/development/python-modules/cmd2/default.nix
> @@ -12,16 +12,21 @@
>    rich-argparse,
>    setuptools-scm,
>    wcwidth,
> +  python,

Ah right, I was unsure.  But the ugly changes get undone on staging (728ba61676f3ca), so this probably isn't worth fixing.
