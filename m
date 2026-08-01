From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus-compose: init at 1.1.0
Date: Sat, 01 Aug 2026 16:25:43 +0000
Message-ID: <548097.rc3696046093@nixpkgs.nixlore.dev>
In-Reply-To: <548097.rc3695968822@nixpkgs.nixlore.dev>
References: <548097@nixpkgs.nixlore.dev> <548097.rc3695968822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548097#discussion_r3696046093
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/incus-compose/package.nix b/pkgs/by-name/in/incus-compose/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  version = "1.1.0";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "lxc";
> +    repo = "incus-compose";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-0xPOWzpNVyjQCFwvGi6v1LITgtI/s4rfAUBjWXbzicU=";

yeah this is my bad. i originally had the docs sub module but forgot to regen the hash when i removed it.
