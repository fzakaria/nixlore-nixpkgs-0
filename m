From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Thu, 05 Feb 2026 20:53:10 +0000
Message-ID: <485285.rc2771107977@nixpkgs.nixlore.dev>
In-Reply-To: <485285.patch.f8ec773b6058@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev> <485285.patch.f8ec773b6058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285#discussion_r2771107977
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -123,26 +161,213 @@ in
> [...]
> +            and take precedence over common environment variables.
> +
> +            See <https://docs.n8n.io/hosting/configuration/environment-variables/task-runners/#javascript-task-runner-configuration>.
> +          '';
> +        };
> +      };
> +
> +      python = {

Can we deduplicate the python and javascript options? If there will be task runners in other languages, this can get hard to maintain.
