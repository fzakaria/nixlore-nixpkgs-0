From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kwi: init at 0.2.0
Date: Tue, 01 Dec 2026 14:49:33 +0000
Message-ID: <581960.rc4755939896@nixpkgs.nixlore.dev>
In-Reply-To: <581960.rc4750833928@nixpkgs.nixlore.dev>
References: <581960@nixpkgs.nixlore.dev> <581960.rc4750833928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581960#discussion_r4755939896
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libghostty-vt/package.nix b/pkgs/by-name/li/libghostty-vt/package.nix
> @@ -8,39 +8,30 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "ghostty-org";
>      repo = "ghostty";
> -    rev = "22d13172cde98a0a4dda05d3d6a3fcb0dd8ed018";
> -    hash = "sha256-tRtgTg/i3w1nFdRHU2IGekfJN8EyP+HARW4MtoUZyqk=";
> +    tag = "vt-${finalAttrs.version}";
> +    hash = "sha256-3XBFm8yq25P9eCdjLWwVwZ0tedWCN39U1FbjYD8C+w4=";
>    };

Yeah, that would make it simpler. At the cost of trusting a separate supply chain. I tend to personally favor sticking with git source but wouldn't block if we want to trust ghostty's release tarballs for simplicity.
