From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] constrict: init at 25.12.1
Date: Sat, 10 Jan 2026 12:28:47 +0000
Message-ID: <478601.rc2678616706@nixpkgs.nixlore.dev>
In-Reply-To: <478601.patch.6f56b0ae1783@nixpkgs.nixlore.dev>
References: <478601@nixpkgs.nixlore.dev> <478601.patch.6f56b0ae1783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478601#discussion_r2678616706
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/constrict/package.nix b/pkgs/by-name/co/constrict/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath finalAttrs.runtimeDeps}
> +    )
> +  '';
> +
> +  meta = {
> +    description = "Compresses your videos to your chosen file size";
> +    homepage = "https://github.com/Wartybix/Constrict";
> +    changelog = "https://github.com/Wartybix/Constrict/releases/tag/${finalAttrs.src.rev}";

```suggestion
    changelog = "https://github.com/Wartybix/Constrict/releases/tag/${finalAttrs.src.tag}";
```
