From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysim: use unversioned cmd2
Date: Sun, 15 Nov 2026 10:49:55 +0000
Message-ID: <588340.rc4578060882@nixpkgs.nixlore.dev>
In-Reply-To: <588340.rc4577887903@nixpkgs.nixlore.dev>
References: <588340@nixpkgs.nixlore.dev> <588340.rc4577887903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588340#discussion_r4578060882
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysim/default.nix b/pkgs/development/python-modules/pysim/default.nix
> @@ -3,7 +3,7 @@
>    asn1tools,
>    bidict,
>    buildPythonPackage,
> -  cmd2_3,
> +  cmd2,

> move the users of `cmd2_4` to `cmd2`

That's happening in https://github.com/NixOS/nixpkgs/pull/588344. We can bump the cmd2 version further in a follow-up PR.



> remove `pythonPackages.cmd2_3` alltogether

There's no need for that. In fact, it's still useful for use with `overrideScope` to create a Python package set with a functioning pysim.
