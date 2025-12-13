From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: fix missing ui png
Date: Sat, 13 Dec 2025 01:34:34 +0000
Message-ID: <470202.rc2615969462@nixpkgs.nixlore.dev>
In-Reply-To: <470202.rc2615969029@nixpkgs.nixlore.dev>
References: <470202@nixpkgs.nixlore.dev> <470202.rc2615969029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470202#discussion_r2615969462
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tribler/package.nix b/pkgs/by-name/tr/tribler/package.nix
> @@ -115,7 +115,7 @@ python3.pkgs.buildPythonApplication {
>    '';
>  
>    postInstall = ''
> -    ln -s ${tribler-webui} $out/lib/python*/site-packages/tribler/ui
> +    ln -s ${tribler-webui} $out/${python312.sitePackages}/tribler/ui

Okay, fine
