From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.dieghernan.selenized-theme: init at 0.2.1
Date: Wed, 01 Jul 2026 13:09:30 +0000
Message-ID: <491774.rc3506154317@nixpkgs.nixlore.dev>
In-Reply-To: <491774.patch.ba3bc7651db5@nixpkgs.nixlore.dev>
References: <491774@nixpkgs.nixlore.dev> <491774.patch.ba3bc7651db5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491774#discussion_r3506154317
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1342,12 +1326,29 @@ let
> [...]
>  
> +      dieghernan.selenized-theme = buildVscodeMarketplaceExtension {
> +        meta = {
> +          changelog = "https://marketplace.visualstudio.com/items?itemName=dieghernan.selenized-theme/changelog";
> +          description = "Dark and light syntax themes with green accents inspired by Selenized by Jan Warchoł";
> +          downloadPage = "https://marketplace.visualstudio.com/items?itemName=dieghernan.selenized-theme";
> +          homepage = "https://github.com/dieghernan/selenized-theme";
> +          licenses = lib.licenses.mit;

```suggestion
          license = lib.licenses.mit;
```
