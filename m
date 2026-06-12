From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-proxy: init at 1.0.0
Date: Fri, 12 Jun 2026 22:36:26 +0000
Message-ID: <530918.rc3406574775@nixpkgs.nixlore.dev>
In-Reply-To: <530918.rc3406419883@nixpkgs.nixlore.dev>
References: <530918@nixpkgs.nixlore.dev> <530918.rc3406419883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530918#discussion_r3406574775
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-proxy/package.nix b/pkgs/by-name/st/stalwart-proxy/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +      lib.licenses.agpl3Only
> +      {
> +        fullName = "Stalwart Enterprise License 2.0 (SELv2) Agreement";
> +        url = "https://github.com/stalwartlabs/proxy/blob/main/LICENSES/LicenseRef-SEL.txt";
> +        free = false;
> +        redistributable = false;
> +      }
> +    ];

Agree. I have opened an issue here: https://support.stalw.art/t/stalwartlabs-proxy-no-code-distinction-between-sel-and-agpl/629
