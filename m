From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {ebtks,n3,inormalize}: update and fix build with CMake >= 4
Date: Sun, 30 Nov 2025 10:46:40 +0000
Message-ID: <464751.rc2573578282@nixpkgs.nixlore.dev>
In-Reply-To: <464751.patch.65222790e011@nixpkgs.nixlore.dev>
References: <464751@nixpkgs.nixlore.dev> <464751.patch.65222790e011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464751#discussion_r2573578282
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n3/n3/package.nix b/pkgs/by-name/n3/n3/package.nix
> @@ -11,37 +11,34 @@
> [...]
> +  version = "1.12.00-unstable-2023-01-19";
>  
>    src = fetchFromGitHub {
>      owner = "BIC-MNI";
>      repo = "N3";
> -    rev = "010fc2ac58ce1d67b8e6a863fac0809d3203cb9b";
> -    sha256 = "06hci7gzhy8p34ggvx7gah2k9yxpwhgmq1cgw8pcd1r82g4rg6kd";
> +    rev = "96194790a577293163b6319d00539c8af45c195e";

Diff: https://github.com/BIC-MNI/N3/compare/010fc2ac58ce1d67b8e6a863fac0809d3203cb9b...96194790a577293163b6319d00539c8af45c195e
