From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia: init at 5.0.0-beta.4
Date: Thu, 23 Jul 2026 16:51:26 +0000
Message-ID: <544908.rc3639878669@nixpkgs.nixlore.dev>
In-Reply-To: <544908.rc3639831226@nixpkgs.nixlore.dev>
References: <544908@nixpkgs.nixlore.dev> <544908.rc3639831226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544908#discussion_r3639878669
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia/package.nix b/pkgs/by-name/no/noctalia/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +
> +  # runtime
> +  git,
> +}:
> +
> +let
> +  # nixpkgs stb doesn't have stb_image_resize2.h which noctalia needs
> +  stb' = stb.overrideAttrs {

true!! i was scared to raise this as an upstream fix as i imagine it could break lots of things
