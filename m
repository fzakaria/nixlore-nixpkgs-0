From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/limesurvey: nginx support
Date: Tue, 07 Oct 2025 17:51:27 +0000
Message-ID: <448680.rc2411449224@nixpkgs.nixlore.dev>
In-Reply-To: <448680.rc2404519683@nixpkgs.nixlore.dev>
References: <448680@nixpkgs.nixlore.dev> <448680.rc2404519683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448680#discussion_r2411449224
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/limesurvey.nix b/nixos/modules/services/web-apps/limesurvey.nix
> @@ -441,15 +411,118 @@ in
> [...]
> +                Options -Indexes
> +                DirectoryIndex index.php
> +              </Directory>
> +            '';
> +          }
> +        ];
> +      };
> +      systemd.services.httpd.after =

Its just I don't know any other service doing it and I am not sure if it has side effects but its probably fine.
