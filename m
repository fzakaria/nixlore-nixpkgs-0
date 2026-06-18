From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] perlPackages: bulk security updates
Date: Thu, 18 Jun 2026 19:35:20 +0000
Message-ID: <533010.rc3438437597@nixpkgs.nixlore.dev>
In-Reply-To: <533010.patch.03a06252a457@nixpkgs.nixlore.dev>
References: <533010@nixpkgs.nixlore.dev> <533010.patch.03a06252a457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533010#discussion_r3438437597
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -11001,6 +11074,31 @@ with self;
>      };
>    };
>  
> +  DistBuild = buildPerlModule rec {

Same question here.
