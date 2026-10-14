From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cloudquery plugins architecture
Date: Wed, 14 Oct 2026 11:04:08 +0000
Message-ID: <573125.rc4269942694@nixpkgs.nixlore.dev>
In-Reply-To: <573125.patch.37f53dcfa006@nixpkgs.nixlore.dev>
References: <573125@nixpkgs.nixlore.dev> <573125.patch.37f53dcfa006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573125#discussion_r4269942694
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cloudquery/plugins/sources.nix b/pkgs/by-name/cl/cloudquery/plugins/sources.nix
> @@ -0,0 +1,27 @@
> [...]
> +      hash = "sha256-oEBGTbU2ppLN7vwNtCYKqHUm8UE6OG5TnKYbLdS2B4w=";
> +    };
> +    vendorHash = "sha256-jDyotlJAma899o4E3/0+EJ8VoAudiYvTgE0q1zrKccg=";
> +    preBuild = ''
> +      rm -rf ./views/athena
> +    '';
> +    doCheck = false;
> +    # Metadata for discovery and documentation

```suggestion
```
