From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kap: init at 3.6.0
Date: Sat, 25 Oct 2025 08:25:39 +0000
Message-ID: <454431.rc2462663308@nixpkgs.nixlore.dev>
In-Reply-To: <454431.patch.e5ac18437d64@nixpkgs.nixlore.dev>
References: <454431@nixpkgs.nixlore.dev> <454431.patch.e5ac18437d64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454431#discussion_r2462663308
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kap/package.nix b/pkgs/by-name/ka/kap/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    description = "An open-source screen recorder built with web technology";
> +    homepage = "https://getkap.co";
> +    license = lib.licenses.mit;
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    maintainers = with lib.maintainers; [ f64u ];
> +    platforms = lib.platforms.darwin;
> +  };
> +

```suggestion
```
