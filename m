From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/69] treewide: move python packages I maintain to finalAttrs
Date: Tue, 06 Jan 2026 20:58:50 +0000
Message-ID: <476981.rc2666272547@nixpkgs.nixlore.dev>
In-Reply-To: <476981.patch.3fa73c6755fe@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev> <476981.patch.3fa73c6755fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981#discussion_r2666272547
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gc/gcovr/package.nix b/pkgs/by-name/gc/gcovr/package.nix
> @@ -82,9 +82,9 @@ python3Packages.buildPythonPackage rec {
>    meta = {
>      description = "Python script for summarizing gcov data";
>      homepage = "https://www.gcovr.com/";
> -    changelog = "https://github.com/gcovr/gcovr/blob/${version}/CHANGELOG.rst";
> +    changelog = "https://github.com/gcovr/gcovr/blob/${finalAttrs.version}/CHANGELOG.rst";

Same
