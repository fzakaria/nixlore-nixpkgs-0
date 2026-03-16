From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] swh: unbreak on `aarch64-darwin`
Date: Mon, 16 Mar 2026 03:29:25 +0000
Message-ID: <498641.rc2937964694@nixpkgs.nixlore.dev>
In-Reply-To: <498641.rc2937662235@nixpkgs.nixlore.dev>
References: <498641@nixpkgs.nixlore.dev> <498641.rc2937662235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498641#discussion_r2937964694
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/swh-scanner/default.nix b/pkgs/development/python-modules/swh-scanner/default.nix
> @@ -65,6 +66,13 @@ buildPythonPackage rec {
>      types-requests
>    ];
>  
> +  disabledTests = lib.optionals (stdenv.hostPlatform.isDarwin) [

Will fix this in the next PR, I forgot to remove them in this PR.
