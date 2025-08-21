From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] keepercommander: init at 17.1.3
Date: Thu, 21 Aug 2025 18:46:56 +0000
Message-ID: <435507.rc2291870662@nixpkgs.nixlore.dev>
In-Reply-To: <435507.patch.ecf2bdef9ad8@nixpkgs.nixlore.dev>
References: <435507@nixpkgs.nixlore.dev> <435507.patch.ecf2bdef9ad8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435507#discussion_r2291870662
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiortc/default.nix b/pkgs/development/python-modules/aiortc/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  ]
> +  ++ lib.optionals (pythonAtLeast "3.13") [
> +    audioop-lts
> +  ];
> +
> +  pythonImportsCheck = [ "aiortc" ];
> +
> +  dontCheckRuntimeDeps = true; # Avoid runtime dependency checks that may fail due to missing ffmpeg or other media libraries.

Why is ffmpeg missing?
