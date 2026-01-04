From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/vscode: add policy config option
Date: Sun, 04 Jan 2026 19:24:18 +0000
Message-ID: <474330.rc2659873752@nixpkgs.nixlore.dev>
In-Reply-To: <474330.patch.981028f29a50@nixpkgs.nixlore.dev>
References: <474330@nixpkgs.nixlore.dev> <474330.patch.981028f29a50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474330#discussion_r2659873752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/vscode.nix b/nixos/modules/programs/vscode.nix
> @@ -36,6 +36,21 @@ in
>        description = "List of extensions to install.";

and for the let in at the top

```
let
  format = pkgs.formats.json { };
in
```
