From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.filesystem.listFilesRecursiveCond: init
Date: Thu, 30 Jul 2026 20:35:32 +0000
Message-ID: <481379.rc3686073926@nixpkgs.nixlore.dev>
In-Reply-To: <481379.patch.1d35fb2f1b42@nixpkgs.nixlore.dev>
References: <481379@nixpkgs.nixlore.dev> <481379.patch.1d35fb2f1b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481379#discussion_r3686073926
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -17,9 +20,7 @@ let
>      packagesFromDirectoryRecursive
>      ;
>  
> -  inherit (lib.strings)
> -    hasSuffix
> -    ;
> +  inherit (lib.strings) hasSuffix;

Nitpick: This seems like noisy formatting that could be removed.
