From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piliplus: init at 1.1.4.1
Date: Mon, 25 Aug 2025 08:10:05 +0000
Message-ID: <436676.rc2297416431@nixpkgs.nixlore.dev>
In-Reply-To: <436676.rc2297116923@nixpkgs.nixlore.dev>
References: <436676@nixpkgs.nixlore.dev> <436676.rc2297116923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436676#discussion_r2297416431
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    copyDesktopItems
> +  ];
> +
> +  buildInputs = [
> +    mpv-unwrapped
> +  ]
> +  ++ mpv-unwrapped.buildInputs
> +  ++ libplacebo.buildInputs;

I removed those dependencies. It does not seem to affect much.
