From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode 1.109.2 -> 1.109.4
Date: Tue, 17 Feb 2026 17:25:26 +0000
Message-ID: <491445.rc2818178552@nixpkgs.nixlore.dev>
In-Reply-To: <491445.patch.ae5cdc92466c@nixpkgs.nixlore.dev>
References: <491445@nixpkgs.nixlore.dev> <491445.patch.ae5cdc92466c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491445#discussion_r2818178552
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -36,17 +36,17 @@ let
> [...]
>  
>    # Please backport all compatible updates to the stable release.
>    # This is important for the extension ecosystem.
> -  version = "1.109.2";
> +  version = "1.109.4";
>  
>    # This is used for VS Code - Remote SSH test
>    rev = "591199df409fbf59b4b52d5ad4ee0470152a9b31";

The `rev` field appears to not have been updated for version 1.109.4. According to the update script (line 40-41 of update-vscode.sh), this field should contain the git commit SHA corresponding to the version tag. When updating from 1.109.2 to 1.109.4, this commit SHA should change to match the new version's tag. Please verify that the rev field contains the correct commit SHA for version 1.109.4 and update it if necessary, along with the corresponding vscodeServer.src hash (line 85).
