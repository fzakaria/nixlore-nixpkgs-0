From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] renode: fix changelog URL
Date: Tue, 28 Apr 2026 14:53:03 +0000
Message-ID: <514427.rc3155075074@nixpkgs.nixlore.dev>
In-Reply-To: <514427.patch.31e27c6026d9@nixpkgs.nixlore.dev>
References: <514427@nixpkgs.nixlore.dev> <514427.patch.31e27c6026d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514427#discussion_r3155075074
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
> @@ -182,7 +182,7 @@ buildDotnetModule rec {
>    passthru.updateScript = ./update.sh;
>  
>    meta = {
> -    changelog = "https://github.com/renode/renode/blob/${version}/CHANGELOG.rst";
> +    changelog = "https://github.com/renode/renode/blob/v${version}/CHANGELOG.rst";

This would be correct, if we would not fetch from a commit.
