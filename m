From: "koibtw" <koibtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] way-edges: init at 0.11.1
Date: Wed, 17 Dec 2025 20:16:19 +0000
Message-ID: <471705.rc2628502661@nixpkgs.nixlore.dev>
In-Reply-To: <471705.patch.06de57de0481@nixpkgs.nixlore.dev>
References: <471705@nixpkgs.nixlore.dev> <471705.patch.06de57de0481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471705#discussion_r2628502661
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/way-edges/package.nix b/pkgs/by-name/wa/way-edges/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  meta = with lib; {
> +    description = " Light weight wayland client focusing on widgets hidden in your screen edge.";
> +    homepage = "https://github.com/way-edges/way-edges";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ denperidge ];
> +    mainProgram = "way-edges";
> +  };

```suggestion
  meta = {
    description = " Light weight wayland client focusing on widgets hidden in your screen edge.";
    homepage = "https://github.com/way-edges/way-edges";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ denperidge ];
    mainProgram = "way-edges";
  };
```
