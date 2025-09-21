From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tt-topology: init at 1.2.13
Date: Sun, 21 Sep 2025 17:32:35 +0000
Message-ID: <444742.rc2366319811@nixpkgs.nixlore.dev>
In-Reply-To: <444742.rc2366312761@nixpkgs.nixlore.dev>
References: <444742@nixpkgs.nixlore.dev> <444742.rc2366312761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444742#discussion_r2366319811
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tt-topology/loosen-deps.patch b/pkgs/development/python-modules/tt-topology/loosen-deps.patch
> @@ -0,0 +1,34 @@
> [...]
> +-  'matplotlib==3.7.4',
> +-  'setuptools==78.1.1',
> ++  'pre-commit>=3.5.0',
> ++  'networkx>=3.1',
> ++  'matplotlib>=3.7.4',
> ++  'setuptools>=78.1.1',
> + ]
> +

Done, forgot that exists
