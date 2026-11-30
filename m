From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dingtalk-workspace-cli: fix shell completions
Date: Mon, 30 Nov 2026 20:52:46 +0000
Message-ID: <588844.rc4745338978@nixpkgs.nixlore.dev>
In-Reply-To: <588844.patch.9bb1fa92736b@nixpkgs.nixlore.dev>
References: <588844@nixpkgs.nixlore.dev> <588844.patch.9bb1fa92736b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588844#discussion_r4745338978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dingtalk-workspace-cli/package.nix b/pkgs/by-name/di/dingtalk-workspace-cli/package.nix
> @@ -22,6 +23,16 @@ buildGoModule (finalAttrs: {
>    proxyVendor = true;
>    vendorHash = "sha256-RYQ78aqd64YNDGBkYXpSJZ1HJZeX5MzU7KytUnRpJmo=";
>  
> +  patches = [
> +    # Fix shell completions: let cobra's hidden `__complete` commands through pre-parse.
> +    # See https://github.com/DingTalk-Real-AI/dingtalk-workspace-cli/pull/1533.

Since this PR is not merged, it must be vendored.
