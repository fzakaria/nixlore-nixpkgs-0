From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradia: add passthru.updateScript, 1.7.1 -> 1.9.0
Date: Sun, 03 Aug 2025 21:28:06 +0000
Message-ID: <430765.rc2250141911@nixpkgs.nixlore.dev>
In-Reply-To: <430765.patch.e63f7497a741@nixpkgs.nixlore.dev>
References: <430765@nixpkgs.nixlore.dev> <430765.patch.e63f7497a741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430765#discussion_r2250141911
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gradia/package.nix b/pkgs/by-name/gr/gradia/package.nix
> @@ -56,7 +57,6 @@ python3Packages.buildPythonApplication rec {
>    ];
>  
>    postInstall = ''
> -    substituteInPlace $out/share/gradia/gradia/ui/image_exporters.py --replace-fail "/bin/bash" "${lib.getExe bash}"

It got fixed in https://github.com/AlexanderVanhee/Gradia/commit/ab59332cc6bf86d2c427b33cc4e94b9a13b86c89

Related Issue: https://github.com/AlexanderVanhee/Gradia/issues/168
Related PR: https://github.com/AlexanderVanhee/Gradia/pull/169
