From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cy: init at 1.12.0
Date: Mon, 02 Nov 2026 19:47:11 +0000
Message-ID: <558654.rc4446971134@nixpkgs.nixlore.dev>
In-Reply-To: <558654.patch.35c954b682a3@nixpkgs.nixlore.dev>
References: <558654@nixpkgs.nixlore.dev> <558654.patch.35c954b682a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558654#discussion_r4446971134
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cy/package.nix b/pkgs/by-name/cy/cy/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +      command = "cy --version";
> +      version = "v${finalAttrs.version}";
> +    };
> +  };
> +
> +  __structuredAttrs = true;
> +
> +  meta = {

Also add the changelog entry: `changelog = "https://github.com/cfoust/cy/blob/${finalAttrs.src.tag}/CHANGELOG.md";`
