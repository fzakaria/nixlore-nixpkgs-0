From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.rust-lang.rust-analyzer: 0.3.2308 -> 0.3.2593
Date: Thu, 25 Sep 2025 14:01:47 +0000
Message-ID: <446008.rc2379242619@nixpkgs.nixlore.dev>
In-Reply-To: <446008.patch.02faac37a06b@nixpkgs.nixlore.dev>
References: <446008@nixpkgs.nixlore.dev> <446008.patch.02faac37a06b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446008#discussion_r2379242619
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix b/pkgs/applications/editors/vscode/extensions/rust-lang.rust-analyzer/default.nix
> @@ -20,13 +20,13 @@ let
> [...]
>  
> -  releaseTag = "2025-02-17";
> +  releaseTag = "2025-08-25";
>  
>    src = fetchFromGitHub {
>      owner = "rust-lang";
>      repo = "rust-analyzer";
>      rev = releaseTag;

You can replace rev with tag here
