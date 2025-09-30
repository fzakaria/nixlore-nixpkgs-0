From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Tue, 30 Sep 2025 15:57:55 +0000
Message-ID: <447265.rc2392116953@nixpkgs.nixlore.dev>
In-Reply-To: <447265.rc2391969106@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev> <447265.rc2391969106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#discussion_r2392116953
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code-bin/package.nix b/pkgs/by-name/cl/claude-code-bin/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +    versionCheckHook
> +    writableTmpDirAsHomeHook
> +  ];
> +  versionCheckKeepEnvironment = [ "HOME" ];
> +  versionCheckProgramArg = "--version";
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = writeScript "update-claude-code" ''

@mirkolenz see https://github.com/xiaoxiangmoe/nixpkgs/commit/1dd7c4694b78b5ee3de39a53d17014fd472900b7
