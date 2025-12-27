From: "massix" <massix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proton-pass: enable on darwin
Date: Sat, 27 Dec 2025 08:06:15 +0000
Message-ID: <472021.rc2649016139@nixpkgs.nixlore.dev>
In-Reply-To: <472021.rc2632455146@nixpkgs.nixlore.dev>
References: <472021@nixpkgs.nixlore.dev> <472021.rc2632455146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472021#discussion_r2649016139
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass/linux.nix b/pkgs/by-name/pr/proton-pass/linux.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://proton.me/download/pass/linux/x64/proton-pass_${version}_amd64.deb";
> +    hash = "sha256-ELA+YV+abjQWhb1EcGe4Of06dw6bsREMoE0EGNa+rKg=";
> +  };
> +
> +  dontConfigure = true;
> +  dontBuild = true;

They are indeed no-op since we're building from a binary package, but leaving them doesn't hurt either. I would personally leave it as is.
