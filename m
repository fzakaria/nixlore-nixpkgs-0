From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyfetch: 1.99.0 -> 2.0.1, add versionCheckHook, add updateScript, adopt
Date: Thu, 21 Aug 2025 19:00:20 +0000
Message-ID: <435632.rc2291897475@nixpkgs.nixlore.dev>
In-Reply-To: <435632.patch.35acc490c5f1@nixpkgs.nixlore.dev>
References: <435632@nixpkgs.nixlore.dev> <435632.patch.35acc490c5f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435632#discussion_r2291897475
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyfetch/package.nix b/pkgs/by-name/hy/hyfetch/package.nix
> @@ -1,44 +1,30 @@
> [...]
> -  pname = "hyfetch";
> -  version = "1.99.0";
> -  pyproject = true;
>  
> -  outputs = [
> -    "out"
> -    "man"
> -  ];

Any reason to remove the man output? I wouldn't say there's a good reason to remove it or to keep it, so I would generally lean towards keeping it.
