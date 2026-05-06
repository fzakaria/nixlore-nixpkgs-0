From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polysh: init at 1.0.4
Date: Wed, 06 May 2026 19:48:04 +0000
Message-ID: <486570.rc3197043896@nixpkgs.nixlore.dev>
In-Reply-To: <486570.patch.495330d3dec4@nixpkgs.nixlore.dev>
References: <486570@nixpkgs.nixlore.dev> <486570.patch.495330d3dec4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486570#discussion_r3197043896
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polysh/package.nix b/pkgs/by-name/po/polysh/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  meta = {
> +    description = "Remote shell multiplexer for executing commands on multiple hosts";
> +    homepage = "https://github.com/innogames/polysh";
> +    license = lib.licenses.gpl2Plus;
> +    maintainers = with lib.maintainers; [ seqizz ];
> +    platforms = lib.platforms.unix;
> +  };
> +}

```suggestion
})
```
