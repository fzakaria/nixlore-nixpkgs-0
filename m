From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flightcore: init at 3.2.2
Date: Mon, 06 Apr 2026 16:47:24 +0000
Message-ID: <506992.rc3040533934@nixpkgs.nixlore.dev>
In-Reply-To: <506992.patch.957bc4efe132@nixpkgs.nixlore.dev>
References: <506992@nixpkgs.nixlore.dev> <506992.patch.957bc4efe132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506992#discussion_r3040533934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flightcore/package.nix b/pkgs/by-name/fl/flightcore/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  };
> +
> +  meta = {
> +    description = "Updater and mod manager for Northstar";
> +    homepage = "https://github.com/R2NorthstarTools/FlightCore";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ username-generic ];
> +    mainProgram = finalAttrs.pname;

```suggestion
    mainProgram = "flightcore";
```
