From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.scenedetect: 0.6.6 -> 0.6.7.1
Date: Sat, 07 Feb 2026 13:44:06 +0000
Message-ID: <487394.rc2777563188@nixpkgs.nixlore.dev>
In-Reply-To: <487394.patch.f454b9f0fb32@nixpkgs.nixlore.dev>
References: <487394@nixpkgs.nixlore.dev> <487394.patch.f454b9f0fb32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487394#discussion_r2777563188
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scenedetect/default.nix b/pkgs/development/python-modules/scenedetect/default.nix
> @@ -22,16 +22,20 @@ let
> [...]
>      owner = "Breakthrough";
>      repo = "PySceneDetect";
>      tag = "v${version}-release";
> -    hash = "sha256-G5NLk6eOpclfrzzHad2KT3uZqydSJU0oF/4L2NIdZe0=";
> +    hash = "sha256-bLR04wn4O23fHC12ZvWwDI7gLGvMhm+YnBOy4zYMPSM=";
>    };
>  
> +  pythonRelaxDeps = [ "click" ];

Related to : https://github.com/Breakthrough/PySceneDetect/issues/521
In : https://github.com/Breakthrough/PySceneDetect/blob/main/requirements.txt
Current version in nixpkgs : 8.3.1
