From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rig: init at 0.7.1
Date: Mon, 15 Dec 2025 22:52:24 +0000
Message-ID: <458304.rc2621115752@nixpkgs.nixlore.dev>
In-Reply-To: <458304.patch.7b4743d93438@nixpkgs.nixlore.dev>
References: <458304@nixpkgs.nixlore.dev> <458304.patch.7b4743d93438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458304#discussion_r2621115752
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rl/rlib-rig/package.nix b/pkgs/by-name/rl/rlib-rig/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  doCheck = false;
> +
> +  meta = {
> +    description = "The R Installation Manager";
> +    homepage = "https://github.com/r-lib/rig";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ giang ];
> +    mainProgram = "rig";

```suggestion
    mainProgram = "rig";
    platforms = lib.platforms.unix;
```
