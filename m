From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vscode: init
Date: Thu, 17 Jul 2025 11:48:41 +0000
Message-ID: <425996.rc2213126287@nixpkgs.nixlore.dev>
In-Reply-To: <425996.patch.93e74db1da84@nixpkgs.nixlore.dev>
References: <425996@nixpkgs.nixlore.dev> <425996.patch.93e74db1da84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425996#discussion_r2213126287
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vscode.nix b/nixos/modules/programs/vscode.nix
> @@ -0,0 +1,68 @@
> [...]
> +{
> +  options.programs.vscode = {
> +    enable = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      example = true;
> +      description = "Whether to enable Vscode.";
> +    };

```suggestion
    enable = lib.mkEnableOption "VSCode editor";
```
