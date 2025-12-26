From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netcoredbg: 3.1.2-1054 -> 3.1.3-1062
Date: Fri, 26 Dec 2025 20:56:05 +0000
Message-ID: <474422.rc2648661558@nixpkgs.nixlore.dev>
In-Reply-To: <474422.patch.33c39e378cb4@nixpkgs.nixlore.dev>
References: <474422@nixpkgs.nixlore.dev> <474422.patch.33c39e378cb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474422#discussion_r2648661558
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netcoredbg/package.nix b/pkgs/by-name/ne/netcoredbg/package.nix
> @@ -12,17 +12,17 @@
> [...]
> +  build = "1062";
> +  release = "3.1.3";
>    version = "${release}-${build}";
> -  hash = "sha256-WORGZXbq6d3sxGqyG8oZSwcBoVaD3D56t9K6PJoKFsM=";
> +  hash = "sha256-Ci4GwHYTCn7BoEG73WsjxyplCCThSF5uVi39lLVZDXY=";
>  
> -  coreclr-version = "v8.0.16";
> +  coreclr-version = "v8.0.22";

Looks like they use dotnet 10 and coreclr 10 now.
https://github.com/Samsung/netcoredbg/blob/3.1.3-1062/CMakeLists.txt#L11
Could we update both as well?
