From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fyne: 1.26.1 -> 1.6.2
Date: Tue, 26 Aug 2025 15:36:55 +0000
Message-ID: <435955.rc2301399494@nixpkgs.nixlore.dev>
In-Reply-To: <435955.patch.13214a8564ba@nixpkgs.nixlore.dev>
References: <435955@nixpkgs.nixlore.dev> <435955.patch.13214a8564ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435955#discussion_r2301399494
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fy/fyne/package.nix b/pkgs/by-name/fy/fyne/package.nix
> @@ -15,16 +15,16 @@
>  
>  buildGoModule rec {
>    pname = "fyne";
> -  version = "1.26.1";
> +  version = "1.6.2";

in case r-ryantm gets confused

```suggestion
	# version "1.26.1" was a typo of "1.6.1", don't "upgrade" to it!
  version = "1.6.2";
```

~~i've also reported this to repology~~

EDIT: seems fyne has gone through many version schema changes, please [report what is the current state to repology](https://repology.org/project/fyne/report), i think "needs version ignore" is the correct case
