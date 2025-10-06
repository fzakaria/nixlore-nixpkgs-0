From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: 1.104.2 -> 1.104.3
Date: Mon, 06 Oct 2025 08:30:44 +0000
Message-ID: <449028.rc2405328349@nixpkgs.nixlore.dev>
In-Reply-To: <449028.patch.2d30849bbdb0@nixpkgs.nixlore.dev>
References: <449028@nixpkgs.nixlore.dev> <449028.patch.2d30849bbdb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449028#discussion_r2405328349
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscode.nix b/pkgs/applications/editors/vscode/vscode.nix
> @@ -36,17 +36,17 @@ let
> [...]
>  
>    # Please backport all compatible updates to the stable release.
>    # This is important for the extension ecosystem.
> -  version = "1.104.2";
> +  version = "1.104.3";
>  
>    # This is used for VS Code - Remote SSH test
>    rev = "e3a5acfb517a443235981655413d566533107e92";

It's because this was not updated for some reason.
