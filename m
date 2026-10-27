From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akeyless: init at 1.143.0
Date: Tue, 27 Oct 2026 20:20:57 +0000
Message-ID: <518105.rc4393693452@nixpkgs.nixlore.dev>
In-Reply-To: <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
References: <518105@nixpkgs.nixlore.dev> <518105.patch.3679c4038a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518105#discussion_r4393693452
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/akeyless/package.nix b/pkgs/by-name/ak/akeyless/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    homepage = "https://www.akeyless.io";
> +    license = lib.licenses.unfree;
> +    mainProgram = "akeyless";
> +    maintainers = with lib.maintainers; [ frantathefranta ];
> +    platforms = lib.attrNames srcs;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +  };
> +}

Closes `(finalAttrs: {` from L32.

```suggestion
})
```
