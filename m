From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix
Date: Mon, 10 Aug 2026 09:34:51 +0000
Message-ID: <548582.rc3748278943@nixpkgs.nixlore.dev>
In-Reply-To: <548582.patch.6cd6e1b1518d@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev> <548582.patch.6cd6e1b1518d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582#discussion_r3748278943
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/python-common.nix b/pkgs/by-name/ce/ceph/python-common.nix
> @@ -21,6 +31,8 @@ ceph-python.pkgs.buildPythonPackage {
>      pyyaml
>    ];
>  
> +  pythonImportsCheck = [ "ceph" ];

Just double checking, is this still required despite the package rename (i.e. `pname = "ceph"`)?

Not a blocker IMHO, just curious.
