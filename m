From: "Djabx" <Djabx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.Google.gemini-cli-vscode-ide-companion: add warning
Date: Fri, 07 Aug 2026 13:12:07 +0000
Message-ID: <549794.rc3735975792@nixpkgs.nixlore.dev>
In-Reply-To: <549794.rc3732210140@nixpkgs.nixlore.dev>
References: <549794@nixpkgs.nixlore.dev> <549794.rc3732210140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549794#discussion_r3735975792
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -116,6 +116,7 @@ buildNpmPackage (finalAttrs: {
>      homepage = "https://github.com/google-gemini/gemini-cli";
>      license = lib.licenses.asl20;
>      sourceProvenance = with lib.sourceTypes; [ fromSource ];
> +    problems.removal.message = "Unpaid tier and Google One users: Gemini CLI will be replaced by Antigravity CLI.";

Taked into account at #522364
