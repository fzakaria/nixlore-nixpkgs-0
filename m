From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncthing: add guiPasswordFile option, add and move Syncthing tests
Date: Fri, 03 Oct 2025 10:37:58 +0000
Message-ID: <446197.rc2401491910@nixpkgs.nixlore.dev>
In-Reply-To: <446197.patch.dffad9dff3a7@nixpkgs.nixlore.dev>
References: <446197@nixpkgs.nixlore.dev> <446197.patch.dffad9dff3a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446197#discussion_r2401491910
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -1406,6 +1406,8 @@ in
>    sympa = runTest ./sympa.nix;
>    syncthing = runTest ./syncthing/syncthing.nix;
>    syncthing-folders = runTest ./syncthing/syncthing-folders.nix;
> +  syncthing-guiPassword = runTest ./syncthing/syncthing-guiPassword.nix;
> +  syncthing-guiPasswordFile = runTest ./syncthing/syncthing-guiPasswordFile.nix;

```suggestion
  syncthing-guiPassword = runTest ./syncthing/guiPassword.nix;
  syncthing-guiPasswordFile = runTest ./syncthing/guiPasswordFile.nix;
```
