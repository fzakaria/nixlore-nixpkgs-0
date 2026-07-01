From: "mcbarton" <mcbarton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus-cpp: init at 0.10.0
Date: Wed, 01 Jul 2026 08:51:22 +0000
Message-ID: <537184.rc3504507905@nixpkgs.nixlore.dev>
In-Reply-To: <537184.rc3502054777@nixpkgs.nixlore.dev>
References: <537184@nixpkgs.nixlore.dev> <537184.rc3502054777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537184#discussion_r3504507905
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

If you include your own c++11 and c++14 kernels they should be compiling the c++ at that standard. My understanding is that they were removed from the standard build, as they won't be able to use widgets through xwidget (see https://discord.com/channels/1235591463472074924/1235591601523396680/1245414261954711675). I never really understood/looked into why that was the case.
