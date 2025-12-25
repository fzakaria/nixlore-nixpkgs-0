From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mquickjs: init at 0-unstable-2026-11-09
Date: Thu, 25 Dec 2025 19:51:45 +0000
Message-ID: <474181.rc2647238827@nixpkgs.nixlore.dev>
In-Reply-To: <474181.patch.1174e2a418da@nixpkgs.nixlore.dev>
References: <474181@nixpkgs.nixlore.dev> <474181.patch.1174e2a418da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474181#discussion_r2647238827
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mq/mquickjs/package.nix b/pkgs/by-name/mq/mquickjs/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  meta = {
> +    homepage = "https://github.com/bellard/mquickjs";
> +    description = "Micro QuickJS Javascript engine for microcontrollers";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ xiaoxiangmoe ];
> +    mainProgram = "mqjs";
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];

```suggestion
```
That's default.
