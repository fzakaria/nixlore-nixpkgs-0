From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: fix missing ui png
Date: Fri, 12 Dec 2025 18:07:19 +0000
Message-ID: <470202.rc2615135501@nixpkgs.nixlore.dev>
In-Reply-To: <470202.rc2615117111@nixpkgs.nixlore.dev>
References: <470202@nixpkgs.nixlore.dev> <470202.rc2615117111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470202#discussion_r2615135501
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tribler/package.nix b/pkgs/by-name/tr/tribler/package.nix
> @@ -115,7 +115,7 @@ python3.pkgs.buildPythonApplication {
>    '';
>  
>    postInstall = ''
> -    ln -s ${tribler-webui} $out/lib/python*/site-packages/tribler/ui
> +    ln -s ${tribler-webui} $out/lib/python3.12/site-packages/tribler/ui

perfect. I was wondering if there was a better way to do that, ty. i'll update and amend the commit.
