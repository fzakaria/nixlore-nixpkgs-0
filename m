From: "rkuklik" <rkuklik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: refactor option organization and integrate ssh
Date: Thu, 29 Jan 2026 17:22:56 +0000
Message-ID: <485079.rc2742727302@nixpkgs.nixlore.dev>
In-Reply-To: <485079.rc2742710979@nixpkgs.nixlore.dev>
References: <485079@nixpkgs.nixlore.dev> <485079.rc2742710979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485079#discussion_r2742727302
X-GitHub-Login: rkuklik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -230,19 +231,41 @@ let
> [...]
> +      [ "services" "kanidm" "enableClient" ]
> +      [ "services" "kanidm" "client" "enable" ]
> +    )
> +    (mkRenamedOptionModule
> +      [ "services" "kanidm" "clientSettings" ]
> +      [ "services" "kanidm" "client" "settings" ]
> +    )
> +    (mkRenamedOptionModule [ "services" "kanidm" "enablePam" ] [ "services" "kanidm" "unix" "enable" ])

I did, but the formatter disagreed. Is there a way to force it to comply?
