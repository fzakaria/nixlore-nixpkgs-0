From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] archivebox: init module and package (re-init?)
Date: Tue, 17 Nov 2026 11:38:25 +0000
Message-ID: <523852.rc4599034660@nixpkgs.nixlore.dev>
In-Reply-To: <523852.r5937720935@nixpkgs.nixlore.dev>
References: <523852@nixpkgs.nixlore.dev> <523852.r5937720935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523852#discussion_r4599034660
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-futures/default.nix b/pkgs/development/python-modules/requests-futures/default.nix
> @@ -35,6 +35,8 @@ buildPythonPackage rec {
>      werkzeug
>    ];
>  
> +  __darwinAllowLocalNetworking = true;

If this is causing this many rebuilds on darwin I assume it should be working already. And it is https://hydra.nixos.org/job/nixpkgs/unstable/python314Packages.requests-futures.aarch64-darwin/all

Why add `__darwinAllowLocalNetworking`?
