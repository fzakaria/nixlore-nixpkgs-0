From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/oo7: module improvements
Date: Thu, 03 Dec 2026 12:31:34 +0000
Message-ID: <544377.rc4784700103@nixpkgs.nixlore.dev>
In-Reply-To: <544377.rc4189406513@nixpkgs.nixlore.dev>
References: <544377@nixpkgs.nixlore.dev> <544377.rc4189406513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544377#discussion_r4784700103
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/lemurs.nix b/nixos/modules/services/display-managers/lemurs.nix
> @@ -57,11 +58,42 @@ in
> [...]
> +          }
> +        ];
> +      };
> +    };
> +
> +    security.pam.services.login = {
>        # See https://github.com/coastalwhite/lemurs/issues/166
>        setLoginUid = false;

@Stunkymonkey Fixed. Please check.
