From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-continuwuity: 0.5.6 -> 0.5.7
Date: Mon, 20 Apr 2026 16:37:02 +0000
Message-ID: <510990.rc3112227688@nixpkgs.nixlore.dev>
In-Reply-To: <510990.rc3103584816@nixpkgs.nixlore.dev>
References: <510990@nixpkgs.nixlore.dev> <510990.rc3103584816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510990#discussion_r3112227688
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/matrix-continuwuity/package.nix b/pkgs/by-name/ma/matrix-continuwuity/package.nix
> @@ -23,47 +23,22 @@ let
> [...]
>            outputs = [ "out" ];
>  
> +          # Unset postPatch, as upstream's version override breaks version-specific sed calls in the original package
> +          postPatch = "";
> +
>            # We aren't building tools, the original package uses this to make sure rocksdb
>            # tools work as expected. Hence we override this and make it empty.
>            preInstall = "";

Sure, I don't mind.
