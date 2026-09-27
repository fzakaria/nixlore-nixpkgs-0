From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aurral: 2.9.1 -> 2.10.0
Date: Sun, 27 Sep 2026 17:09:48 +0000
Message-ID: <566932.rc4116201117@nixpkgs.nixlore.dev>
In-Reply-To: <566932@nixpkgs.nixlore.dev>
References: <566932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566932#discussion_r4116201117
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix
> @@ -124,6 +124,8 @@ buildPythonPackage (finalAttrs: {
>    };
>    pyproject = true;
>  
> +  pythonRelaxDeps = [ "lap" ];

I see no reason to do it: we already provide a fresh `lap`. Please explain.
