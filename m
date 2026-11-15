From: "jeyemwey" <jeyemwey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysim: use unversioned cmd2
Date: Sun, 15 Nov 2026 09:48:35 +0000
Message-ID: <588340.rc4577887903@nixpkgs.nixlore.dev>
In-Reply-To: <588340.patch.158c58061f18@nixpkgs.nixlore.dev>
References: <588340@nixpkgs.nixlore.dev> <588340.patch.158c58061f18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588340#discussion_r4577887903
X-GitHub-Login: jeyemwey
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

Given the [linked policy](https://github.com/NixOS/nixpkgs/pull/579111#pullrequestreview-5907006454), I'd suggest to remove `pythonPackages.cmd2_3` and `pythonPackages.cmd2_4` alltogether, and move the users of `cmd2_4` to `cmd2`. At that point, cmd2 could be updated to `4.4.2` ([current latest release](https://github.com/python-cmd2/cmd2/releases)).

Open for discussion, maybe in another PR?
