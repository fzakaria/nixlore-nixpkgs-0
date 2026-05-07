From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.affinegap: Revert "1.12 -> 2"
Date: Thu, 07 May 2026 12:39:56 +0000
Message-ID: <517093.rc3201461271@nixpkgs.nixlore.dev>
In-Reply-To: <517093.patch.75b977b49c1b@nixpkgs.nixlore.dev>
References: <517093@nixpkgs.nixlore.dev> <517093.patch.75b977b49c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517093#discussion_r3201461271
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/affinegap/default.nix b/pkgs/development/python-modules/affinegap/default.nix
> @@ -41,6 +41,8 @@ buildPythonPackage rec {
>      "affinegap"
>    ];
>  
> +  passthru.skipBulkUpdate = true;

Please add a comment with the reason.
