From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] various: fix `meta.changelog` in orphaned packages, batch 1
Date: Wed, 29 Apr 2026 18:42:07 +0000
Message-ID: <514815.rc3163363336@nixpkgs.nixlore.dev>
In-Reply-To: <514815.patch.502750842ee5@nixpkgs.nixlore.dev>
References: <514815@nixpkgs.nixlore.dev> <514815.patch.502750842ee5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514815#discussion_r3163363336
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/amazonwebservices.amazon-q-vscode/default.nix b/pkgs/applications/editors/vscode/extensions/amazonwebservices.amazon-q-vscode/default.nix
> @@ -12,7 +12,7 @@ vscode-utils.buildVscodeMarketplaceExtension (finalAttrs: {
>    };
>  
>    meta = {
> -    changelog = "https://github.com/aws/aws-toolkit-vscode/releases/tag/amazonq%2Fv${finalAttrs.version}";
> +    # changelog = "https://github.com/aws/aws-toolkit-vscode/releases/tag/amazonq%2Fv${finalAttrs.version}";

a bit hesitant here, whether deletion (like in Frawk's case) or commenting out is the better choice
