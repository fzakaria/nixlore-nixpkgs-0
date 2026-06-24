From: "taranarmo" <taranarmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {vscode-extensions.Google.gemini-cli-vscode-ide-companion,gemini-cli,gemini-cli-bin}: add warning
Date: Wed, 24 Jun 2026 08:59:36 +0000
Message-ID: <522364.rc3465832362@nixpkgs.nixlore.dev>
In-Reply-To: <522364.rc3293401242@nixpkgs.nixlore.dev>
References: <522364@nixpkgs.nixlore.dev> <522364.rc3293401242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522364#discussion_r3465832362
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -112,6 +112,7 @@ buildNpmPackage (finalAttrs: {
>      homepage = "https://github.com/google-gemini/gemini-cli";
>      license = lib.licenses.asl20;
>      sourceProvenance = with lib.sourceTypes; [ fromSource ];
> +    knownVulnerabilities = [ "gemini-cli will be deprecated and removed in a future release." ];

Honestly, I stopped following Google's plans on maintaining gemini-cli vs antigravity-cli, it seems like the former won't be deprecated for a while but kept for corporate users, though e.g. `home-manager` renamed the gemini-cli module to antigravity-cli already https://github.com/nix-community/home-manager/pull/9365
