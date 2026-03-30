From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] typesense: 29.0 -> 30.2; python3Packages.typesense: 1.3.0 -> 2.0.0
Date: Mon, 30 Mar 2026 09:32:39 +0000
Message-ID: <503394.rc3008628293@nixpkgs.nixlore.dev>
In-Reply-To: <503394.patch.5f00f710c1b2@nixpkgs.nixlore.dev>
References: <503394@nixpkgs.nixlore.dev> <503394.patch.5f00f710c1b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503394#discussion_r3008628293
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typesense/default.nix b/pkgs/development/python-modules/typesense/default.nix
> @@ -40,17 +47,23 @@ buildPythonPackage rec {
> [...]
> +    respx
>    ];
>    disabledTestMarks = [ "open_ai" ];
>    disabledTests = [ "import_typing_extensions" ];
>  
>    __darwinAllowLocalNetworking = true;
>  
> +  pytestFlags = [ "-vv" ];

Why do we have to increase the verbosity? if there is a reason, please add a note.
