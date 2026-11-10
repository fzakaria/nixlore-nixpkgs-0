From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-migrate: init at 1.0.7; stalwart-migrate-enterprise: init at 1.0.7
Date: Tue, 10 Nov 2026 00:38:19 +0000
Message-ID: <579319.rc4519713898@nixpkgs.nixlore.dev>
In-Reply-To: <579319.rc4519633628@nixpkgs.nixlore.dev>
References: <579319@nixpkgs.nixlore.dev> <579319.rc4519633628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579319#discussion_r4519713898
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7148,6 +7148,8 @@ with pkgs;
>      enableAirplay2 = true;
>    };
>  
> +  stalwart-migrate-enterprise = stalwart-migrate.enterprise;

oh yea, forgot all-packages alias is more or less deprecated at this point. Have moved it to `/by-name/`
