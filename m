From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vscode: system-wide policies option
Date: Tue, 03 Mar 2026 12:30:51 +0000
Message-ID: <496195.rc2877989179@nixpkgs.nixlore.dev>
In-Reply-To: <496195.patch.4663b523782d@nixpkgs.nixlore.dev>
References: <496195@nixpkgs.nixlore.dev> <496195.patch.4663b523782d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496195#discussion_r2877989179
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vscode.nix b/nixos/modules/programs/vscode.nix
> @@ -7,6 +7,7 @@
>  
>  let
>    cfg = config.programs.vscode;
> +  format = pkgs.formats.json { };

```suggestion
  jsonFormat = pkgs.formats.json { };
```
