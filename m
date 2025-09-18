From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gophertube: init at 2.8.0
Date: Thu, 18 Sep 2025 16:06:52 +0000
Message-ID: <433755.rc2360087345@nixpkgs.nixlore.dev>
In-Reply-To: <433755.rc2359069648@nixpkgs.nixlore.dev>
References: <433755@nixpkgs.nixlore.dev> <433755.rc2359069648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433755#discussion_r2360087345
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophertube/package.nix b/pkgs/by-name/go/gophertube/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  propagatedUserEnvPkgs = [
> +    yt-dlp
> +    mpv
> +    fzf
> +    chafa
> +  ];

The executable expects them to be installed and available in `PATH`.  I think this is the only clean way of doing it.
