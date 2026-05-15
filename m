From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-utils: add unpackVsixSetupHook
Date: Fri, 15 May 2026 08:15:01 +0000
Message-ID: <464215.rc3246822005@nixpkgs.nixlore.dev>
In-Reply-To: <464215.rc3233710732@nixpkgs.nixlore.dev>
References: <464215@nixpkgs.nixlore.dev> <464215.rc3233710732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464215#discussion_r3246822005
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -6,10 +6,18 @@
> [...]
>    jq,
>    vscode-extension-update-script,
>  }:
>  let
> +  unpackVsixSetupHook = makeSetupHook {
> +    name = "unpack-vsix-setup-hook";
> +    substitutions = {
> +      unzip = "${unzip}/bin/unzip";

How do I fix this? I've never cross-compiled vsix before.
