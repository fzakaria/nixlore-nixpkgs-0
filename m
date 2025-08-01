From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crush: init at 0.1.10
Date: Fri, 01 Aug 2025 04:57:55 +0000
Message-ID: <429934.rc2246909096@nixpkgs.nixlore.dev>
In-Reply-To: <429934.rc2246714076@nixpkgs.nixlore.dev>
References: <429934@nixpkgs.nixlore.dev> <429934.rc2246714076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429934#discussion_r2246909096
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crush/package.nix b/pkgs/by-name/cr/crush/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X=github.com/charmbracelet/crush/internal/version.Version=${version}"
> +  ];
> +
> +  # doCheck = false;
> +  checkFlags = [ "-skip=TestMain" ];
> +

To make it more robust, in case an update breaks it in the future?
