From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbit-manage: 4.7.1 -> 4.8.0
Date: Fri, 05 Jun 2026 15:39:55 +0000
Message-ID: <526081.rc3363719858@nixpkgs.nixlore.dev>
In-Reply-To: <526081.patch.7fdb2326f00d@nixpkgs.nixlore.dev>
References: <526081@nixpkgs.nixlore.dev> <526081.patch.7fdb2326f00d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526081#discussion_r3363719858
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbit-manage/package.nix b/pkgs/by-name/qb/qbit-manage/package.nix
> @@ -43,7 +43,7 @@ python3Packages.buildPythonApplication rec {
>    pythonRelaxDeps = [
>      "croniter"
>      "fastapi"
> -    "gitpython"
> +    "qbittorrent-api"

Why was gitpython removed? Its still in the dependencies 
[StuffAnThings/qbit_manage@`v4.7.1...v4.8.0`#diff-50c86b7ed8](https://github.com/StuffAnThings/qbit_manage/compare/v4.7.1...v4.8.0#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711R24)
