From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piliplus: init at 1.1.4.1
Date: Mon, 25 Aug 2025 05:07:04 +0000
Message-ID: <436676.rc2297124411@nixpkgs.nixlore.dev>
In-Reply-To: <436676.rc2297116923@nixpkgs.nixlore.dev>
References: <436676@nixpkgs.nixlore.dev> <436676.rc2297116923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436676#discussion_r2297124411
X-GitHub-Login: RossComputerGuy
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

That's a concerning amount to be missing.

https://github.com/NixOS/nixpkgs/blob/dcf1d0bddebf420c8482ffb6a63ee5d0a1a3c5f1/pkgs/by-name/li/libplacebo/package.nix#L51-L66
https://github.com/NixOS/nixpkgs/blob/5a0711127cd8b916c3d3128f473388c8c79df0da/pkgs/applications/video/mpv/default.nix#L166-L226
