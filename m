From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode-extensions.Google.gemini-cli-vscode-ide-companion: add warning
Date: Thu, 06 Aug 2026 22:23:44 +0000
Message-ID: <549794.rc3732190145@nixpkgs.nixlore.dev>
In-Reply-To: <549794.patch.657aef169227@nixpkgs.nixlore.dev>
References: <549794@nixpkgs.nixlore.dev> <549794.patch.657aef169227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549794#discussion_r3732190145
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/gemini-cli/package.nix b/pkgs/by-name/ge/gemini-cli/package.nix
> @@ -116,6 +116,7 @@ buildNpmPackage (finalAttrs: {
>      homepage = "https://github.com/google-gemini/gemini-cli";
>      license = lib.licenses.asl20;
>      sourceProvenance = with lib.sourceTypes; [ fromSource ];
> +    problems.removal.message = "Unpaid tier and Google One users: Gemini CLI will be replaced by Antigravity CLI.";

You can also add URLs:
```suggestion
    problems.removal = {
      message = "Unpaid tier and Google One users: Gemini CLI will be replaced by Antigravity CLI.";
      urls = [
        "https://developers.googleblog.com/an-important-update-transitioning-gemini-cli-to-antigravity-cli/"
      ];
    };
```
