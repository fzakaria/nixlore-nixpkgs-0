From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] way-edges: init at 0.11.1
Date: Sat, 20 Dec 2025 09:30:33 +0000
Message-ID: <471705.rc2636964639@nixpkgs.nixlore.dev>
In-Reply-To: <471705.patch.06de57de0481@nixpkgs.nixlore.dev>
References: <471705@nixpkgs.nixlore.dev> <471705.patch.06de57de0481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471705#discussion_r2636964639
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/way-edges/package.nix b/pkgs/by-name/wa/way-edges/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    "--cfg tokio_unstable"
> +    "--cfg tokio_uring"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = " Light weight wayland client focusing on widgets hidden in your screen edge.";

```suggestion
    description = "Wayland client focusing on widgets hidden in your screen edge";
```
https://github.com/NixOS/nixpkgs/tree/master/pkgs#meta-attributes
