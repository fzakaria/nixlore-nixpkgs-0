From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-aw: init at 0.68.3
Date: Fri, 24 Apr 2026 14:36:55 +0000
Message-ID: <490246.rc3138403162@nixpkgs.nixlore.dev>
In-Reply-To: <490246.rc2806416514@nixpkgs.nixlore.dev>
References: <490246@nixpkgs.nixlore.dev> <490246.rc2806416514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490246#discussion_r3138403162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-aw/package.nix b/pkgs/by-name/gh/gh-aw/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    "-s"
> +    "-w"
> +    "-X"
> +    "main.version=${finalAttrs.version}"
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.github.com/gh-aw";

That's wrong but doesn't matter that much.
