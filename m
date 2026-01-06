From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/69] treewide: move python packages I maintain to finalAttrs
Date: Tue, 06 Jan 2026 21:03:04 +0000
Message-ID: <476981.rc2666283698@nixpkgs.nixlore.dev>
In-Reply-To: <476981.patch.ec6e4687ffb0@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev> <476981.patch.ec6e4687ffb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981#discussion_r2666283698
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esper/default.nix b/pkgs/development/python-modules/esper/default.nix
> @@ -26,8 +26,8 @@ buildPythonPackage rec {
>    meta = {
>      description = "ECS (Entity Component System) for Python";
>      homepage = "https://github.com/benmoran56/esper";
> -    changelog = "https://github.com/benmoran56/esper/blob/${src.rev}/RELEASE_NOTES";
> +    changelog = "https://github.com/benmoran56/esper/blob/${finalAttrs.src.rev}/RELEASE_NOTES";

I'll stop commenting on changelogs now... sorry!
