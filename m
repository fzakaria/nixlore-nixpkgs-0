From: "MaxwellDupre" <MaxwellDupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Infinidream: init at 0.16.1
Date: Sat, 19 Sep 2026 07:06:24 +0000
Message-ID: <564296.rc4052512500@nixpkgs.nixlore.dev>
In-Reply-To: <564296.rc4048793499@nixpkgs.nixlore.dev>
References: <564296@nixpkgs.nixlore.dev> <564296.rc4048793499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564296#discussion_r4052512500
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/infinidream/package.nix b/pkgs/by-name/in/infinidream/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "e-dream-ai";
> +    repo = "client";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-sMnin5FDGFQy2YxMigE1RXkuCsEQYiF9g5b8zwJJ0h0=";
> +  };

done
