From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix
Date: Mon, 03 Aug 2026 22:10:47 +0000
Message-ID: <548582.rc3708026861@nixpkgs.nixlore.dev>
In-Reply-To: <548582.patch.6cd6e1b1518d@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev> <548582.patch.6cd6e1b1518d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582#discussion_r3708026861
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/python-common.nix b/pkgs/by-name/ce/ceph/python-common.nix
> @@ -30,5 +30,8 @@ ceph-python.pkgs.buildPythonPackage {
>      "test_valid_addr"
>    ];
>  
> +  # importlib.metadata.PackageNotFoundError: No package metadata was found for ceph-common

Looks like the package name is just `ceph`, shall we rename it? https://github.com/ceph/ceph/blob/696cf11d2cd67e21759ec694199dd3e7c1d72599/src/python-common/pyproject.toml#L2
