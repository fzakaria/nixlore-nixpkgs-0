From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbmd: init at 0.13-unstable-2025-08-08
Date: Thu, 02 Oct 2025 08:01:05 +0000
Message-ID: <447938.rc2397596352@nixpkgs.nixlore.dev>
In-Reply-To: <447938.patch.35e9a405b185@nixpkgs.nixlore.dev>
References: <447938@nixpkgs.nixlore.dev> <447938.patch.35e9a405b185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447938#discussion_r2397596352
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mb/mbmd/package.nix b/pkgs/by-name/mb/mbmd/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  env.CGO_ENABLED = 0; # NOTE: Pure Go
> +
> +  meta = with lib; {
> +    description = "ModBus Measurement Daemon - simple reading of data from ModBus meters and grid inverters";
> +    homepage = "https://github.com/volkszaehler/mbmd";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ tsandrini ];

```suggestion
    maintainers = with lib.maintainers; [ tsandrini ];
```
