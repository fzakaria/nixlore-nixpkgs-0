From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyclopts: 4.10.2 -> 4.16.0
Date: Sun, 24 May 2026 17:56:57 +0000
Message-ID: <514199.rc3295080430@nixpkgs.nixlore.dev>
In-Reply-To: <514199.patch.be032485b33b@nixpkgs.nixlore.dev>
References: <514199@nixpkgs.nixlore.dev> <514199.patch.be032485b33b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514199#discussion_r3295080430
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cyclopts/default.nix b/pkgs/development/python-modules/cyclopts/default.nix
> @@ -47,7 +53,6 @@ buildPythonPackage (finalAttrs: {
>    optional-dependencies = {
>      trio = [ trio ];
>      yaml = [ pyyaml ];
> -    docs = [ sphinx ];

I removed it because the actual docs group contains more dependencies

https://github.com/BrianPugh/cyclopts/blob/be2b4295f4632315ae1e49c8f3799bc71086a751/pyproject.toml#L36-L44

And all of them seem internal. I also couldn't find any references to `cyclopts[docs]` on GitHub
https://github.com/search?q=+%22cyclopts[docs]%22&type=code
