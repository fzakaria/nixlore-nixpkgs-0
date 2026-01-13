From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argonaut: init at 2.14.1
Date: Tue, 13 Jan 2026 06:45:27 +0000
Message-ID: <474068.rc2685062439@nixpkgs.nixlore.dev>
In-Reply-To: <474068.rc2679618870@nixpkgs.nixlore.dev>
References: <474068@nixpkgs.nixlore.dev> <474068.rc2679618870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474068#discussion_r2685062439
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argonaut/package.nix b/pkgs/by-name/ar/argonaut/package.nix
> @@ -0,0 +1,57 @@
> +{
> +  pkgs,
> +  lib,
> +  fetchFromGitHub,
> +  testers,
> +  argonaut,

I believe the pattern [used for `buf`](https://github.com/NixOS/nixpkgs/blob/eb2e801b4a64c39366b1aff0fa542906fed2a409/pkgs/by-name/bu/buf/package.nix#L83) would be preferable. That would allow dropping the `argonaut` parameter.
