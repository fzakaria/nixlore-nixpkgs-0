From: "imcquee" <imcquee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lazycommit: init at 1.4.0
Date: Mon, 02 Feb 2026 20:23:25 +0000
Message-ID: <485372.rc2756018752@nixpkgs.nixlore.dev>
In-Reply-To: <485372.patch.bf11ee597009@nixpkgs.nixlore.dev>
References: <485372@nixpkgs.nixlore.dev> <485372.patch.bf11ee597009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485372#discussion_r2756018752
X-GitHub-Login: imcquee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazycommit/package.nix b/pkgs/by-name/la/lazycommit/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +        "--version-regex"
> +        "^v([0-9.]+)$"
> +      ];
> +    };
> +  };
> +
> +  meta = {
> +    description = "Simple cli for genrate git commits";

generate spelling
