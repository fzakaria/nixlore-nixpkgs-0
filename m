From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdirsyncer: 0.19.3 -> 0.20.0
Date: Mon, 01 Sep 2025 06:13:40 +0000
Message-ID: <438244.rc2312979939@nixpkgs.nixlore.dev>
In-Reply-To: <438244.rc2310213638@nixpkgs.nixlore.dev>
References: <438244@nixpkgs.nixlore.dev> <438244.rc2310213638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438244#discussion_r2312979939
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
> @@ -29,36 +29,22 @@
> [...]
> -        # https://github.com/pimutils/vdirsyncer/pull/1185
> -        url = "https://github.com/pimutils/vdirsyncer/commit/164559ad7a95ed795ce4ae8d9b287bd27704742d.patch";
> -        hash = "sha256-nUGvkBnHr8nVPpBuhQ5GjaRs3QSxokdZUEIsOrQ+lpo=";
> -      }
> -    )
> -  ];
> -
>    nativeBuildInputs = [

fixed in a commit (under your name) with all your cleanup suggestions. Thank you very much!
