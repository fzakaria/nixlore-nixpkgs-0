From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirsearch: fix changelog url
Date: Sun, 05 Jul 2026 21:18:28 +0000
Message-ID: <515003.rc3525647877@nixpkgs.nixlore.dev>
In-Reply-To: <515003.patch.ba96ddaecb30@nixpkgs.nixlore.dev>
References: <515003@nixpkgs.nixlore.dev> <515003.patch.ba96ddaecb30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515003#discussion_r3525647877
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dirsearch/default.nix b/pkgs/development/python-modules/dirsearch/default.nix
> @@ -114,7 +114,7 @@ buildPythonPackage rec {
>    ];
>  
>    meta = {
> -    changelog = "https://github.com/maurosoria/dirsearch/releases/tag/${version}";
> +    changelog = "https://github.com/maurosoria/dirsearch/releases/tag/v${version}";

I would have used: finalAttrs.src.tag instead. This would reduce duplications.
