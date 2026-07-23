From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocq-core_9_3: init at 9.3+rc1
Date: Thu, 23 Jul 2026 12:11:51 +0000
Message-ID: <544800.rc3637966927@nixpkgs.nixlore.dev>
In-Reply-To: <544800.rc3637943238@nixpkgs.nixlore.dev>
References: <544800@nixpkgs.nixlore.dev> <544800.rc3637943238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544800#discussion_r3637966927
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix
> @@ -351,6 +352,7 @@ rec {
>    coqPackages_9_0 = mkCoqPackages (mkCoq "9.0" rocqPackages_9_0);
>    coqPackages_9_1 = mkCoqPackages (mkCoq "9.1" rocqPackages_9_1);
>    coqPackages_9_2 = mkCoqPackages (mkCoq "9.2" rocqPackages_9_2);
> +  coqPackages_9_3 = mkCoqPackages (mkCoq "9.3" rocqPackages_9_2);

No, good catch, fixed
