From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firebird_3: 3.0.13 -> 3.0.14; firebird_4: 4.0.6 -> 4.0.7; firebird_5: init at 5.0.4
Date: Thu, 23 Apr 2026 23:10:31 +0000
Message-ID: <511515.rc3134461592@nixpkgs.nixlore.dev>
In-Reply-To: <511515.patch.64984288bc49@nixpkgs.nixlore.dev>
References: <511515@nixpkgs.nixlore.dev> <511515.patch.64984288bc49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511515#discussion_r3134461592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8009,6 +8009,7 @@ with pkgs;
>    dovecot_pigeonhole_2_4 = dovecot_pigeonhole;
>  
>    inherit (callPackages ../servers/firebird { })
> +    firebird_5
>      firebird_4
>      firebird_3

As a next step we should remove firebird_3
