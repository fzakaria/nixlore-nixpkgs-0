From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electrum: fix building, update 4.6.0 -> 4.6.2
Date: Sat, 01 Nov 2025 17:38:41 +0000
Message-ID: <456881.rc2483811251@nixpkgs.nixlore.dev>
In-Reply-To: <456881.patch.b80435486ea0@nixpkgs.nixlore.dev>
References: <456881@nixpkgs.nixlore.dev> <456881.patch.b80435486ea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456881#discussion_r2483811251
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
> @@ -22,12 +23,12 @@ let
>  in
>  python3.pkgs.buildPythonApplication rec {
>    pname = "electrum";
> -  version = "4.6.0";
> +  version = "4.6.2";
>    format = "setuptools";

Would be nice if we can update this to pyproject = true
