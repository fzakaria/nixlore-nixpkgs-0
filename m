From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vscode: init
Date: Thu, 17 Jul 2025 11:49:25 +0000
Message-ID: <425996.rc2213127672@nixpkgs.nixlore.dev>
In-Reply-To: <425996.patch.93e74db1da84@nixpkgs.nixlore.dev>
References: <425996@nixpkgs.nixlore.dev> <425996.patch.93e74db1da84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425996#discussion_r2213127672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vscode.nix b/nixos/modules/programs/vscode.nix
> @@ -0,0 +1,68 @@
> [...]
> +    };
> +
> +    defaultEditor = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = ''
> +        When enabled, installs Vscode and configures Vscode to be the default editor
> +        using the EDITOR environment variable. Respects the package setting.

```suggestion
        using the EDITOR environment variable.
```
It would be very surprising if it wouldn't 😅
