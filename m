From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helix-db: 2.1.3 -> 2.3.3
Date: Tue, 31 Mar 2026 07:05:07 +0000
Message-ID: <505030.rc3013939367@nixpkgs.nixlore.dev>
In-Reply-To: <505030.rc3012797162@nixpkgs.nixlore.dev>
References: <505030@nixpkgs.nixlore.dev> <505030.rc3012797162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505030#discussion_r3013939367
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix-db/package.nix b/pkgs/by-name/he/helix-db/package.nix
> @@ -10,21 +10,16 @@
> [...]
> +    hash = "sha256-Qr6rrZx9wXQm4l7HqmGz3PXRJHuV3lUZMcGMH+sOPDY=";
>    };
>  
> -  cargoHash = "sha256-KrrbQwxhqtO8ISq7WWSo67t58dOuI3gS/9nesVCIq+0=";
> -
> -  patches = [
> -    #There are no feature yet
> -    ./disable-updates.patch

My bad, I removed it just so I could build (because patch mismatches) and forgot to deal with it. I have pushed the updated patch back.
