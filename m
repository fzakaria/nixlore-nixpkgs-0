From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: fix runtime on .NET 8
Date: Tue, 17 Feb 2026 20:11:11 +0000
Message-ID: <491267.rc2818864652@nixpkgs.nixlore.dev>
In-Reply-To: <491267.rc2817422394@nixpkgs.nixlore.dev>
References: <491267@nixpkgs.nixlore.dev> <491267.rc2817422394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491267#discussion_r2818864652
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/av/avdump3/package.nix b/pkgs/by-name/av/avdump3/package.nix
> @@ -1,39 +1,133 @@
> [...]
> +      "--version-regex"
> +      "B(\\d+)-GitHubRelease"
> +    ];
> +  };
> 
>    meta = {
> -    mainProgram = "avdump3";
> +    mainProgram = "AVDump3CL";

Yeah, I can add an alias.
