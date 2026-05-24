From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {vscode-extensions.Google.gemini-cli-vscode-ide-companion,gemini-cli,gemini-cli-bin}: add warning
Date: Sun, 24 May 2026 18:33:37 +0000
Message-ID: <522364.rc3295123050@nixpkgs.nixlore.dev>
In-Reply-To: <522364.rc3293401242@nixpkgs.nixlore.dev>
References: <522364@nixpkgs.nixlore.dev> <522364.rc3293401242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522364#discussion_r3295123050
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -112,6 +112,7 @@ buildNpmPackage (finalAttrs: {
>      homepage = "https://github.com/google-gemini/gemini-cli";
>      license = lib.licenses.asl20;
>      sourceProvenance = with lib.sourceTypes; [ fromSource ];
> +    knownVulnerabilities = [ "gemini-cli will be deprecated and removed in a future release." ];

`meta.problems` is quite new, i think we might be in the first to use it :D 
- https://github.com/NixOS/nixpkgs/issues/523712
