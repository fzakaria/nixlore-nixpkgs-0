From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devpi-web: init at 5.0.1
Date: Tue, 10 Mar 2026 17:42:27 +0000
Message-ID: <495637.rc2913421674@nixpkgs.nixlore.dev>
In-Reply-To: <495637.rc2910919254@nixpkgs.nixlore.dev>
References: <495637@nixpkgs.nixlore.dev> <495637.rc2910919254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495637#discussion_r2913421674
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devpi-web/default.nix b/pkgs/development/python-modules/devpi-web/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    devpi-common
> +    devpi-server
> +    docutils
> +    pygments
> +    pyramid
> +    pyramid-chameleon
> +    readme-renderer
> +    readme-renderer.optional-dependencies.md

@Prince213 Should be addressed in [e3be550](https://github.com/NixOS/nixpkgs/pull/495637/commits/e3be55090c5848de4f6537ca8eb15edd94ccdafb)

Good catch indeed. Weird to me that nixpkgs-review didn't catch this when building.
