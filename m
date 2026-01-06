From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/69] treewide: move python packages I maintain to finalAttrs
Date: Tue, 06 Jan 2026 22:00:42 +0000
Message-ID: <476981.rc2666429899@nixpkgs.nixlore.dev>
In-Reply-To: <476981.rc2666279865@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev> <476981.rc2666279865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981#discussion_r2666429899
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crossandra/default.nix b/pkgs/development/python-modules/crossandra/default.nix
> @@ -33,10 +33,10 @@ buildPythonPackage rec {
>    '';
>  
>    meta = {
> -    changelog = "https://github.com/trag1c/crossandra/blob/${src.rev}/CHANGELOG.md";
> +    changelog = "https://github.com/trag1c/crossandra/blob/${finalAttrs.src.rev}/CHANGELOG.md";

both seems to work, but i can use `finalAttrs.src.tag`
