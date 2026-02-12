From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Thu, 12 Feb 2026 11:43:44 +0000
Message-ID: <485285.rc2798411813@nixpkgs.nixlore.dev>
In-Reply-To: <485285.rc2798028206@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev> <485285.rc2798028206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285#discussion_r2798411813
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -128,13 +150,157 @@ in
> [...]
> +          )
> +        );
> +        default = { };
> +        defaultText = lib.literalExpression ''
> +          {
> +            javascript = {
> +              enable = true;
> +              command = "''${pkgs.n8n}/bin/n8n-task-runner";

I didn't know we could specify the binary name like that. Thanks !
