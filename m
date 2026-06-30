From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus-cpp: init at 0.10.0
Date: Tue, 30 Jun 2026 22:58:52 +0000
Message-ID: <537184.rc3502290500@nixpkgs.nixlore.dev>
In-Reply-To: <537184.rc3502054777@nixpkgs.nixlore.dev>
References: <537184@nixpkgs.nixlore.dev> <537184.rc3502054777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537184#discussion_r3502290500
X-GitHub-Login: thomasjm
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

Oh okay -- FWIW, if I start a notebook with `cpp14-kernel`, it does start up and run code. Is it not really doing C++ 14 in this case?

I can add a `c23-kernel` output then! I'm not too familiar with OpenMP, is there any other packaging I should be doing for that here?
