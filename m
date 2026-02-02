From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pi-coding-agent: init at 0.58.3
Date: Mon, 02 Feb 2026 19:00:00 +0000
Message-ID: <486230.rc2755800797@nixpkgs.nixlore.dev>
In-Reply-To: <486230.patch.8690f4bc167e@nixpkgs.nixlore.dev>
References: <486230@nixpkgs.nixlore.dev> <486230.patch.8690f4bc167e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486230#discussion_r2755800797
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pi-coding-agent/package.nix b/pkgs/by-name/pi/pi-coding-agent/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    url = "https://registry.npmjs.org/@mariozechner/pi-coding-agent/-/pi-coding-agent-${finalAttrs.version}.tgz";
> +    hash = "sha256-6JQY10SnWjQ2Usa4gq1p47EpzOfgGGW5CBEGwChqcqQ=";
> +  };
> +
> +  npmDepsHash = "sha256-LfPwE7eA1bs7sfsoP7P206SRaKvBtdxRH3S4fw81vmg=";
> +
> +  postPatch = ''
> +    cp ${./package-lock.json} package-lock.json

the upstrema package-lock.json should be used unless there's a compelling reason not to use it
