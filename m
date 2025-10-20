From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] top-level/all-packages: remove overwriting by-name callPackage
Date: Mon, 20 Oct 2025 18:52:04 +0000
Message-ID: <453948.rc2445838456@nixpkgs.nixlore.dev>
In-Reply-To: <453948.patch.b10a6ade5129@nixpkgs.nixlore.dev>
References: <453948@nixpkgs.nixlore.dev> <453948.patch.b10a6ade5129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453948#discussion_r2445838456
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -51,7 +51,7 @@ let
>    # This is used for VS Code - Remote SSH test
>    rev = "7d842fb85a0275a4a8e4d7e040d2625abbf7f084";
>  in
> -callPackage ./generic.nix {
> +callPackage ./generic.nix { } {

```suggestion
buildVscode {
```
