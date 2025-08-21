From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyfetch: 1.99.0 -> 2.0.1, add versionCheckHook, add updateScript, adopt
Date: Thu, 21 Aug 2025 19:11:43 +0000
Message-ID: <435632.rc2291917273@nixpkgs.nixlore.dev>
In-Reply-To: <435632.rc2291897475@nixpkgs.nixlore.dev>
References: <435632@nixpkgs.nixlore.dev> <435632.rc2291897475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435632#discussion_r2291917273
X-GitHub-Login: Defelo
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

Thanks, I completely missed that one. I actually rewrote the derivation from scratch and then reverted those parts that haven't changed, and somehow I forgot the output attribute.
