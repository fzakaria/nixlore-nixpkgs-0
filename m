From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cx-freeze: fix build
Date: Mon, 23 Mar 2026 07:40:05 +0000
Message-ID: <502380.rc2973362389@nixpkgs.nixlore.dev>
In-Reply-To: <502380.rc2973343707@nixpkgs.nixlore.dev>
References: <502380@nixpkgs.nixlore.dev> <502380.rc2973343707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502380#discussion_r2973362389
X-GitHub-Login: Sigmanificient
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

Can you give me ore details? Here what i see
https://github.com/user-attachments/assets/dd539d60-ea51-478c-b8bd-1a8e377e2633
