From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlgg: init at 20260721
Date: Fri, 13 Nov 2026 19:45:14 +0000
Message-ID: <546715.rc4567854148@nixpkgs.nixlore.dev>
In-Reply-To: <546715.patch.b247fea8f5fc@nixpkgs.nixlore.dev>
References: <546715@nixpkgs.nixlore.dev> <546715.patch.b247fea8f5fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546715#discussion_r4567854148
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlgg/package.nix b/pkgs/by-name/sq/sqlgg/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "SQL query parser and binding code generator for C#, C++, Java, OCaml";
> +    homepage = "https://ygrek.org/p/sqlgg/";
> +    license = lib.licenses.gpl2;

```suggestion
    license = lib.licenses.gpl2Only;
```
