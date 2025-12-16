From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snipt: init at 0.1.0
Date: Tue, 16 Dec 2025 05:09:32 +0000
Message-ID: <468877.rc2621807582@nixpkgs.nixlore.dev>
In-Reply-To: <468877.patch.2f0431535fc1@nixpkgs.nixlore.dev>
References: <468877@nixpkgs.nixlore.dev> <468877.patch.2f0431535fc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468877#discussion_r2621807582
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snipt/package.nix b/pkgs/by-name/sn/snipt/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      by replacing short text shortcuts with longer content.
> +      Just type a prefix (like `:`) followed by your shortcut,
> +      and snipt automatically expands it into your predefined text.
> +    '';
> +    homepage = "https://github.com/snipt/snipt";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ chillcicada ];
> +    mainProgram = "snipt";

```suggestion
    mainProgram = "snipt";
    platforms = lib.platforms.unix;
```
