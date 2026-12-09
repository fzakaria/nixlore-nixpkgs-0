From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] culmus-fancy: init at 0.0.20240129.1
Date: Wed, 09 Dec 2026 19:36:50 +0000
Message-ID: <552619.rc4862469036@nixpkgs.nixlore.dev>
In-Reply-To: <552619.patch.eb2178d26027@nixpkgs.nixlore.dev>
References: <552619@nixpkgs.nixlore.dev> <552619.patch.eb2178d26027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552619#discussion_r4862469036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209193650.LY-FbMYK1yFnPJtJTQEnWu3UtY5b7Qd_o8m6WPv8Ax4@z>

> diff --git a/pkgs/by-name/cu/culmus-fancy/package.nix b/pkgs/by-name/cu/culmus-fancy/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "culmus-fancy";
> +  version = "0.0.20240129.1";
> +
> +  # Each font is maintained independently and upstream doesn't provide
> +  # versioned links. Downloading directly would break on update.

```suggestion
```
