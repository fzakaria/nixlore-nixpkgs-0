From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authsock-filter: init at 0.1.39
Date: Thu, 12 Feb 2026 11:00:53 +0000
Message-ID: <478393.rc2798207070@nixpkgs.nixlore.dev>
In-Reply-To: <478393.patch.9c80c326bdea@nixpkgs.nixlore.dev>
References: <478393@nixpkgs.nixlore.dev> <478393.patch.9c80c326bdea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478393#discussion_r2798207070
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authsock-filter/package.nix b/pkgs/by-name/au/authsock-filter/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +    hash = "sha256-jr5i25PZZwDwik7EB5Npxe4e6xS7hk8+hMdhFZ1+lGg=";
> +  };
> +
> +  cargoHash = "sha256-qTEhsUeWF56ttAuUHaRACT1/Ed4TQBO2DW4cyQuIa4U=";
> +
> +  meta = {
> +    description = "SSH agent proxy with filtering and logging";
> +    homepage = "https://github.com/kawaz/authsock-filter";

```suggestion
    homepage = "https://github.com/kawaz/authsock-filter";
    changelog = "https://github.com/kawaz/authsock-filter/releases/tag/v${finalAttrs.version}";

```
