From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] inventree-part-import: init at 1.9.2
Date: Thu, 19 Feb 2026 22:40:23 +0000
Message-ID: <485482.rc2830507206@nixpkgs.nixlore.dev>
In-Reply-To: <485482.rc2830280115@nixpkgs.nixlore.dev>
References: <485482@nixpkgs.nixlore.dev> <485482.rc2830280115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485482#discussion_r2830507206
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree-part-import/package.nix b/pkgs/by-name/in/inventree-part-import/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    version = "0.19.0";
> +    src = fetchFromGitHub {
> +      owner = "inventree";
> +      repo = "inventree-python";
> +      tag = "0.19.0";
> +      hash = "sha256-38VGCFoJ7i+oB2LuqRwi5joe7Nd/VKlhWEZnZAg8z10=";
> +    };
> +  });

It's a generic library that may have other consumers. I kind of assumed by default the latest version should be packaged and that consumers with issues can either use relaxdeps or pin a specific version like I have. 

What would be the preferred implementation if another package depended on the latest version of this library?
