From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add Gramps Web packages
Date: Fri, 25 Sep 2026 10:08:03 +0000
Message-ID: <566475.rc4103468036@nixpkgs.nixlore.dev>
In-Reply-To: <566475.patch.db1544a0646f@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev> <566475.patch.db1544a0646f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475#discussion_r4103468036
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gramps-object-query-language/default.nix b/pkgs/development/python-modules/gramps-object-query-language/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  pythonImportsCheck = [ "gramps_object_query_language" ];
> +
> +  meta = {
> +    description = "Gramps query language and compiler to SQL for gramps-web-api";
> +    homepage = "https://github.com/dsblank/gramps-object-query-language";
> +    changelog = "https://github.com/dsblank/gramps-object-query-language/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.agpl3Only;

```suggestion
    license = lib.licenses.agpl3Plus;
```

https://github.com/dsblank/gramps-object-query-language/blob/main/pyproject.toml#L10
