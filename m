From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.wakatime.vscode-wakatime 25.3.2 -> 25.4.0
Date: Sun, 16 Nov 2025 11:41:13 +0000
Message-ID: <458825.rc2531868876@nixpkgs.nixlore.dev>
In-Reply-To: <458825.patch.0a95ce3f479f@nixpkgs.nixlore.dev>
References: <458825@nixpkgs.nixlore.dev> <458825.patch.0a95ce3f479f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458825#discussion_r2531868876
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/WakaTime.vscode-wakatime/default.nix b/pkgs/applications/editors/vscode/extensions/WakaTime.vscode-wakatime/default.nix
> @@ -1,16 +1,21 @@
> [...]
>      publisher = "WakaTime";
> -    version = "25.3.2";
> -    hash = "sha256-xX1vejS8zoidcI6fnp7vvtSw4rMHIe2IF4JQJB5hvqs=";
> +    version = "25.4.0";
> +    hash = "sha256-furuRhQPcK9r4G878WKD9BiQuiwRbn+pJpNWAbpIgOw=";
>    };
>  
> +  passthru.updateScript = vscode-extension-update-script { };

```suggestion
```
this is default
