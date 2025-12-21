From: "ArmelClo" <ArmelClo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vship: init at 4.0.2
Date: Sun, 21 Dec 2025 14:03:25 +0000
Message-ID: <472730.rc2637844674@nixpkgs.nixlore.dev>
In-Reply-To: <472730.rc2637538806@nixpkgs.nixlore.dev>
References: <472730@nixpkgs.nixlore.dev> <472730.rc2637538806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472730#discussion_r2637844674
X-GitHub-Login: ArmelClo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vship/vship.nix b/pkgs/development/libraries/vship/vship.nix
> @@ -0,0 +1,50 @@
> [...]
> +  fetchFromGitHub,
> +  rocmPackages,
> +  cudaPackages,
> +  autoAddDriverRunpath,
> +  pkg-config,
> +  ffms,
> +  ffmpeg-headless,
> +  nvidia ? false,

I have renamed `nvidia` to `gpuBackend`, it is now a enum that only accept `"cuda"` or `"rocm"`
