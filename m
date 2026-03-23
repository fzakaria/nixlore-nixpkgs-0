From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cx-freeze: fix build
Date: Mon, 23 Mar 2026 07:34:49 +0000
Message-ID: <502380.rc2973343707@nixpkgs.nixlore.dev>
In-Reply-To: <502380.patch.a793a02f5bd0@nixpkgs.nixlore.dev>
References: <502380@nixpkgs.nixlore.dev> <502380.patch.a793a02f5bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502380#discussion_r2973343707
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cx-freeze/default.nix b/pkgs/development/python-modules/cx-freeze/default.nix
> @@ -84,10 +83,16 @@ buildPythonPackage rec {
>      writableTmpDirAsHomeHook
>      versionCheckHook
>    ];
> +
>    versionCheckProgram = "${placeholder "out"}/bin/cxfreeze";

I don't think this is needed any longer
