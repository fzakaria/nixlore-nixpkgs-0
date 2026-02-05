From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llmster: init at 0.0.5-2
Date: Thu, 05 Feb 2026 09:54:21 +0000
Message-ID: <485978.rc2768068757@nixpkgs.nixlore.dev>
In-Reply-To: <485978.rc2766524472@nixpkgs.nixlore.dev>
References: <485978@nixpkgs.nixlore.dev> <485978.rc2766524472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485978#discussion_r2768068757
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llmster/package.nix b/pkgs/by-name/ll/llmster/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    description = "CLI tool for LM Studio - discover, download, and run local LLMs";
> +    homepage = "https://lmstudio.ai";
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ mirkolenz ];
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    mainProgram = "llmster";
> +    platforms = lib.attrNames platforms;
> +    hydraPlatforms = [ ];

Thanks for catching this, it's an artifact from my own CI system (I wanted to prevent uploading to my Cachix instance since its rather large). I'll remove it for nixpkgs 😄
