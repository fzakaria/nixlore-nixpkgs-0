From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anytype-cli: init at 0.3.1
Date: Fri, 15 May 2026 13:34:00 +0000
Message-ID: <516438.rc3248517445@nixpkgs.nixlore.dev>
In-Reply-To: <516438.patch.dbfd4dad535d@nixpkgs.nixlore.dev>
References: <516438@nixpkgs.nixlore.dev> <516438.patch.dbfd4dad535d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516438#discussion_r3248517445
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype-cli/package.nix b/pkgs/by-name/an/anytype-cli/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  pname = "anytype-cli";
> +  version = "0.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "anyproto";
> +    repo = "anytype-cli";
> +    rev = "c9806cf483bce688fb60e68edea005e3d35c3f46";

If we are following the upstream versions, why not just use `tag = "v${finalAttrs.version}"`? Is there any reason why we are pinning to a specific commit here?
