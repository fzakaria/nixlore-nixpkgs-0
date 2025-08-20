From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fio-plot: 1.1.16
Date: Wed, 20 Aug 2025 00:57:57 +0000
Message-ID: <435004.rc2286721865@nixpkgs.nixlore.dev>
In-Reply-To: <435004.rc2286072528@nixpkgs.nixlore.dev>
References: <435004@nixpkgs.nixlore.dev> <435004.rc2286072528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435004#discussion_r2286721865
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fio_plot/default.nix b/pkgs/development/python-modules/fio_plot/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  dependencies = with python.pkgs; [
> +    numpy
> +    matplotlib
> +    pillow
> +    pyan3
> +    rich
> +  ];
> +

Don't forget the import check
