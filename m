From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browser-sync: init at 3.0.3
Date: Sat, 21 Mar 2026 20:56:04 +0000
Message-ID: <487195.rc2970234176@nixpkgs.nixlore.dev>
In-Reply-To: <487195.patch.11ba0a3685bf@nixpkgs.nixlore.dev>
References: <487195@nixpkgs.nixlore.dev> <487195.patch.11ba0a3685bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487195#discussion_r2970234176
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/browser-sync/package.nix b/pkgs/by-name/br/browser-sync/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "BrowserSync";
> +    repo = "browser-sync";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-AQZfSdzAGsLnZf7q5YWy5v4W4Iv3f0s4eOV1tC7yhXw=";
> +  };
> +
> +  postPatch = ''
> +    cp ${./package-lock.json} package-lock.json

Why don't we use upstream's `package-lock.json`? It's not nice to vendor 5.6k lines.
