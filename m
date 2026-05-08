From: "fxai" <fxai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] subjack: init at 3.0.0
Date: Fri, 08 May 2026 16:37:48 +0000
Message-ID: <517998.rc3210018830@nixpkgs.nixlore.dev>
In-Reply-To: <517998.rc3209851415@nixpkgs.nixlore.dev>
References: <517998@nixpkgs.nixlore.dev> <517998.rc3209851415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517998#discussion_r3210018830
X-GitHub-Login: fxai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/subjack/package.nix b/pkgs/by-name/su/subjack/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  version = "3.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "haccer";
> +    repo = "subjack";
> +    rev = "v${version}";
> +    hash = "sha256-AHzBPtMpXy8ZG+lh7PpcvkJkdUal3ONhEQIhMVFSx+A=";
> +  };

Updated to use finalAttrs and tag.
