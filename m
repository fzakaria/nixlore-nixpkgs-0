From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] prisma, prisma-engines: 6.19.0 -> 7.0.1
Date: Fri, 19 Dec 2025 16:12:27 +0000
Message-ID: <472380.rc2635575821@nixpkgs.nixlore.dev>
In-Reply-To: <472380.rc2635543978@nixpkgs.nixlore.dev>
References: <472380@nixpkgs.nixlore.dev> <472380.rc2635543978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472380#discussion_r2635575821
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prisma-engines_6/package.nix b/pkgs/by-name/pr/prisma-engines_6/package.nix
> @@ -12,14 +11,14 @@
> [...]
> -  version = "6.19.0";
> +  pname = "prisma-engines_6";
> +  version = "6.19.1";
>  
>    src = fetchFromGitHub {
>      owner = "prisma";
>      repo = "prisma-engines";
>      rev = version;

Done! https://github.com/NixOS/nixpkgs/pull/472380/commits/312848e061354d892094e1ca564e4e49738c17fd
