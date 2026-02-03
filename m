From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: bump electron to v39
Date: Tue, 03 Feb 2026 15:53:07 +0000
Message-ID: <486574.rc2759761385@nixpkgs.nixlore.dev>
In-Reply-To: <486574.patch.1324fb4122a7@nixpkgs.nixlore.dev>
References: <486574@nixpkgs.nixlore.dev> <486574.patch.1324fb4122a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486574#discussion_r2759761385
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
> @@ -13,7 +13,7 @@
>    nodejs_22,
>  }:
>  let
> -  electron = electron_37;
> +  electron = electron_39;

~~Locally, I have tested multiple versions of Electron (38, 39, 40), and they all seem to work with the latest version.
I think it is better to remove the version constraint on Electron.~~
Edit: ignore this
