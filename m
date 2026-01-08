From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] claude-code: 2.0.76 -> 2.1.1
Date: Thu, 08 Jan 2026 08:02:35 +0000
Message-ID: <477986.rc2671318801@nixpkgs.nixlore.dev>
In-Reply-To: <477986.rc2671312154@nixpkgs.nixlore.dev>
References: <477986@nixpkgs.nixlore.dev> <477986.rc2671312154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477986#discussion_r2671318801
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix b/pkgs/applications/editors/vscode/extensions/anthropic.claude-code/default.nix
> @@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
>    mktplcRef = {
>      name = "claude-code";
>      publisher = "anthropic";
> -    version = "2.0.75";
> -    hash = "sha256-PA7eL4TZTFYVlImXnZCw6aWjrLXl7/KndnkU3D2t1jw=";
> +    version = "2.1.1";
> +    hash = "sha256-28vuJwUDHcJAVqnHsIVw1t6DXAhzMqmgh0MHC+mcmJQ=";

it should not be allowed to change uploads after release like this IMHO, but we already had this multiple times...

Will update!
