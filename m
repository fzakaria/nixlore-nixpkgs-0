From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Thu, 05 Feb 2026 20:24:22 +0000
Message-ID: <485285.rc2770999152@nixpkgs.nixlore.dev>
In-Reply-To: <485285.r3759223541@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev> <485285.r3759223541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285#discussion_r2770999152
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n-task-runner-launcher/package.nix b/pkgs/by-name/n8/n8n-task-runner-launcher/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  meta = {
> +    description = "Launcher for n8n task runners";
> +    homepage = "https://github.com/n8n-io/task-runner-launcher";
> +    license = lib.licenses.sustainableUse;
> +    maintainers = with lib.maintainers; [ sweenu ];
> +    mainProgram = "n8n-task-runner-launcher";
> +  };
> +}

```suggestion
})
```
