From: "mcbarton" <mcbarton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus-cpp: init at 0.10.0
Date: Tue, 30 Jun 2026 21:55:25 +0000
Message-ID: <537184.rc3502054777@nixpkgs.nixlore.dev>
In-Reply-To: <537184.patch.1e45dae2aae9@nixpkgs.nixlore.dev>
References: <537184@nixpkgs.nixlore.dev> <537184.patch.1e45dae2aae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537184#discussion_r3502054777
X-GitHub-Login: mcbarton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4409,12 +4409,13 @@ with pkgs;
>      jre = jre8;
>    };
>  
> -  inherit (callPackage ../applications/editors/jupyter-kernels/xeus-cling { })
> +  inherit (callPackage ../applications/editors/jupyter-kernels/xeus-cpp { })
>      cpp11-kernel
>      cpp14-kernel

https://github.com/user-attachments/assets/3c270111-acc8-4d9f-a167-01923f24c2f3
In case it matters xeus-cpp doesn't have a c++11 or c++14 kernel. It also has C23 and C++23 kernels which can use OpenMP.
