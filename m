From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] biliup{,-unwrapped}: init at 1.4.3, drop biliup-rs and create alias
Date: Mon, 07 Dec 2026 11:35:57 +0000
Message-ID: <580073.rc4824710060@nixpkgs.nixlore.dev>
In-Reply-To: <580073.patch.51a918f0144d@nixpkgs.nixlore.dev>
References: <580073@nixpkgs.nixlore.dev> <580073.patch.51a918f0144d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580073#discussion_r4824710060
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261207113557.2cioLcA3MTtPpxRxs01JuiwsC0y2GiWp22XjHfF3av8@z>

> diff --git a/pkgs/by-name/bi/biliup-unwrapped/package.nix b/pkgs/by-name/bi/biliup-unwrapped/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    frontendDist = buildNpmPackage {
> +      pname = "biliup-frontend";
> +      inherit (finalAttrs) version src;
> +
> +      __structuredAttrs = true;
> +      strictDeps = true;
> +
> +      # Needs to bind to a local port.

This comment is useless as it just literally describes the line below. A useful comment should explain why.
