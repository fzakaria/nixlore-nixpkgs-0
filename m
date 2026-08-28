From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnut: init at 1.1
Date: Fri, 28 Aug 2026 23:36:55 +0000
Message-ID: <557061.rc3884712642@nixpkgs.nixlore.dev>
In-Reply-To: <557061.patch.5b0311f77991@nixpkgs.nixlore.dev>
References: <557061@nixpkgs.nixlore.dev> <557061.patch.5b0311f77991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557061#discussion_r3884712642
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pn/pnut/package.nix b/pkgs/by-name/pn/pnut/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "udem-dlteam";
> +    repo = "pnut";
> +    tag = "pnut-${finalAttrs.version}";
> +    hash = "sha256-q0JoW8Tw25m+Hp9W/LxzC3yt78J1AmeV1G3h41RHIOI=";
> +  };
> +
> +  preInstall = "mkdir -p $out/bin";

This looks like a makefile bug upstream
