From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.timm: 1.0.24 -> 1.0.25
Date: Fri, 06 Mar 2026 19:46:18 +0000
Message-ID: <493480.rc2897552560@nixpkgs.nixlore.dev>
In-Reply-To: <493480.patch.2236517ed2c4@nixpkgs.nixlore.dev>
References: <493480@nixpkgs.nixlore.dev> <493480.patch.2236517ed2c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493480#discussion_r2897552560
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -79,41 +79,40 @@ let
> [...]
> +  ];
> +
> +  # postPatch = ''
> +  #   substituteInPlace test/test_pipelines.py \
> +  #     --replace-fail \
> +  #       "from transformers import (" \
> +  #       "from transformers.pipelines import ("
> +  # '';

Drop these commented out sections>
