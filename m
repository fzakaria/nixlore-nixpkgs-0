From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] xeus-cpp: init at 0.10.0
Date: Wed, 02 Sep 2026 00:58:15 +0000
Message-ID: <558639.rc3909795025@nixpkgs.nixlore.dev>
In-Reply-To: <558639.patch.8ed8cdeb3c44@nixpkgs.nixlore.dev>
References: <558639@nixpkgs.nixlore.dev> <558639.patch.8ed8cdeb3c44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558639#discussion_r3909795025
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4632,6 +4632,7 @@ with pkgs;
>      cpp2a-kernel
>      xeus-cling
>      ;
> +  xeus-cpp = (callPackage ../applications/editors/jupyter-kernels/xeus-cpp { }).xeus-cpp;

I would spell this 
```suggestion
  inherit (callPackage ../applications/editors/jupyter-kernels/xeus-cpp { }) xeus-cpp;
```
, for what it's worth.
