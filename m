From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thumbor: init at 7.7.7
Date: Sun, 16 Nov 2025 16:17:10 +0000
Message-ID: <442841.rc2532058692@nixpkgs.nixlore.dev>
In-Reply-To: <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
References: <442841@nixpkgs.nixlore.dev> <442841.patch.3e5ebb749443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442841#discussion_r2532058692
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thumbor/package.nix b/pkgs/by-name/th/thumbor/package.nix
> @@ -0,0 +1,141 @@
> [...]
> +    ffmpeg
> +  ];
> +
> +  nativeCheckInputs = [
> +    python3.pkgs.pytestCheckHook
> +    gifsicle
> +    libjpeg
> +    ffmpeg

Maybe `gifsicle`, `ffmpeg` and `jpegtran` should be added to a bash wrapper around the daemon? This doesn't seem like a test only thing
