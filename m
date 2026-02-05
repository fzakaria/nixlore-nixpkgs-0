From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Thu, 05 Feb 2026 20:20:04 +0000
Message-ID: <485285.rc2770984736@nixpkgs.nixlore.dev>
In-Reply-To: <485285.r3759223541@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev> <485285.r3759223541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285#discussion_r2770984736
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n-task-runner-python/package.nix b/pkgs/by-name/n8/n8n-task-runner-python/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +in
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "n8n-task-runner-python";
> +  version = "2.4.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "n8n-io";
> +    repo = "n8n";

Same: should we merge this with the n8n package?
