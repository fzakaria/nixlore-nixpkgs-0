From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-utils: add unpackVsixSetupHook
Date: Mon, 08 Dec 2025 17:16:54 +0000
Message-ID: <464215.rc2599454253@nixpkgs.nixlore.dev>
In-Reply-To: <464215.patch.e24a734076ea@nixpkgs.nixlore.dev>
References: <464215@nixpkgs.nixlore.dev> <464215.patch.e24a734076ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464215#discussion_r2599454253
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -63,7 +71,7 @@ let
>          # This cannot be removed, it is used by some extensions.
>          installPrefix = "share/vscode/extensions/${vscodeExtUniqueId}";
>  
> -        nativeBuildInputs = [ unzip ] ++ nativeBuildInputs;

Great! I would take a carefully look through since removing `unzip` is technically a breaking change. So just make sure it's not being used anywhere else in the vscode extensions.
