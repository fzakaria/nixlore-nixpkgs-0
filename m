From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jspecify: init at 1.0.0
Date: Fri, 15 Aug 2025 01:31:07 +0000
Message-ID: <433781.rc2278051437@nixpkgs.nixlore.dev>
In-Reply-To: <433781.patch.6098ce731ce1@nixpkgs.nixlore.dev>
References: <433781@nixpkgs.nixlore.dev> <433781.patch.6098ce731ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433781#discussion_r2278051437
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jspecify/package.nix b/pkgs/by-name/js/jspecify/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    homepage = "https://jspecify.dev";
> +    description = "Standard Annotations for Java Static Analysis";
> +    license = lib.licenses.asl20;
> +    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
> +    platforms = lib.platforms.unix;
> +    maintainers = with lib.maintainers; [ msgilligan ];
> +  };
> +}

```suggestion
})
```
