From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.torch-bin: fix, 2.10.0 -> 2.11.0
Date: Tue, 21 Apr 2026 22:19:05 +0000
Message-ID: <502804.rc3120590630@nixpkgs.nixlore.dev>
In-Reply-To: <502804.patch.078e047e45bb@nixpkgs.nixlore.dev>
References: <502804@nixpkgs.nixlore.dev> <502804.patch.078e047e45bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502804#discussion_r3120590630
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin/default.nix b/pkgs/development/python-modules/torch/bin/default.nix
> @@ -87,8 +90,16 @@ buildPythonPackage {
>      "libcuda.so.1"
>    ];
>  
> +  pythonRemoveDeps = [

Which upstream change causes this to be an issue?
