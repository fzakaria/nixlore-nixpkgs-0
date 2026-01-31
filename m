From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/{act,gitea-actions}-runner: refactor, nixos/forgejo-runner: init
Date: Sat, 31 Jan 2026 14:36:14 +0000
Message-ID: <485596.rc2749628552@nixpkgs.nixlore.dev>
In-Reply-To: <485596.patch.5d3e1c817980@nixpkgs.nixlore.dev>
References: <485596@nixpkgs.nixlore.dev> <485596.patch.5d3e1c817980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485596#discussion_r2749628552
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitea-actions-runner.nix b/nixos/modules/services/continuous-integration/gitea-actions-runner.nix
> @@ -1,3 +1,11 @@
> +let
> +  attributeName = "gitea-actions-runner";
> +  mainProgram = "act_runner";

Shouldn't this be retrieved from `pkgs.${attributeName}.meta.mainProgram`?
