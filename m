From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradia: add passthru.updateScript, 1.7.1 -> 1.9.0
Date: Sun, 03 Aug 2025 21:55:17 +0000
Message-ID: <430765.rc2250149602@nixpkgs.nixlore.dev>
In-Reply-To: <430765.rc2250141911@nixpkgs.nixlore.dev>
References: <430765@nixpkgs.nixlore.dev> <430765.rc2250141911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430765#discussion_r2250149602
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradia/package.nix b/pkgs/by-name/gr/gradia/package.nix
> @@ -56,7 +57,6 @@ python3Packages.buildPythonApplication rec {
>    ];
>  
>    postInstall = ''
> -    substituteInPlace $out/share/gradia/gradia/ui/image_exporters.py --replace-fail "/bin/bash" "${lib.getExe bash}"

Yep!
