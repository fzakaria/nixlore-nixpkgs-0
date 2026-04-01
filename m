From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Wed, 01 Apr 2026 06:02:38 +0000
Message-ID: <497465.rc3019957986@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3019957986
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,235 @@
> [...]
> +          --ignore-scripts \
> +          --no-progress \
> +          --frozen-lockfile \
> +          --filter ./apps/desktop \
> +          --filter ./apps/server \
> +          --filter ./apps/web \
> +          --filter ./packages/contracts \
> +          --filter ./packages/shared

Are the `./`es needed?
