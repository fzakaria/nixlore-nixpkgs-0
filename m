From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easytier.services.default: init
Date: Wed, 07 Jan 2026 20:09:21 +0000
Message-ID: <476861.rc2669927657@nixpkgs.nixlore.dev>
In-Reply-To: <476861.rc2669856512@nixpkgs.nixlore.dev>
References: <476861@nixpkgs.nixlore.dev> <476861.rc2669856512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476861#discussion_r2669927657
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/easytier/service.nix b/pkgs/by-name/ea/easytier/service.nix
> @@ -0,0 +1,196 @@
> [...]
> +        "nss-lookup.target"
> +      ];
> +      wantedBy = [ "multi-user.target" ];
> +      path = [
> +        cfg.package
> +        iproute2
> +        bash
> +      ];

Not sure, I'm not familiar with packaging `easytier`. @L-Trump Could you take a look at this?
