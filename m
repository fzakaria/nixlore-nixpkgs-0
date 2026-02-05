From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: package n8n runners and enable them in the module
Date: Thu, 05 Feb 2026 20:21:31 +0000
Message-ID: <485285.rc2770989628@nixpkgs.nixlore.dev>
In-Reply-To: <485285.r3759223541@nixpkgs.nixlore.dev>
References: <485285@nixpkgs.nixlore.dev> <485285.r3759223541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485285#discussion_r2770989628
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/n8/n8n-task-runner-launcher/package.nix b/pkgs/by-name/n8/n8n-task-runner-launcher/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-kfwI3Qy0Zh4fQ+SYX9fvdDEV2Gdu4qGD3ZOb5Z10Bbc=";
> +  };
> +
> +  vendorHash = "sha256-5dcIELsNFGB5qTmfpY/YRWeN2z9GdanysGw4Lqpfsi0=";
> +
> +  postInstall = ''
> +    mv $out/bin/launcher $out/bin/n8n-task-runner-launcher
> +  '';

```suggestion
  '';
  
  passthru.updateScript = nix-update-script { };
```
