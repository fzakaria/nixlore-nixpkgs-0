From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elastic-agent
Date: Fri, 20 Feb 2026 00:48:52 +0000
Message-ID: <488750.rc2830844030@nixpkgs.nixlore.dev>
In-Reply-To: <488750.patch.576a800171a5@nixpkgs.nixlore.dev>
References: <488750@nixpkgs.nixlore.dev> <488750.patch.576a800171a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488750#discussion_r2830844030
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elastic-agent/package.nix b/pkgs/by-name/el/elastic-agent/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +      }
> +      .${stdenv.hostPlatform.system};
> +    hash =
> +      {
> +        x86_64-linux = "sha256-NR+86/mss/Kol1AQX1orNHjI6GouHWg8UkQj4xO65qo=";
> +        aarch64-linux = "sha256-cN3yEyD/aKp5kvNF2zr1gfSrQo0ZBWuZq3mJftzfgbo=";
> +      }
> +      .${stdenv.hostPlatform.system};

This should get an "or throw Unsupported system" to not generate a syntax error on other platforms.
