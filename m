From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add Gramps Web packages
Date: Fri, 25 Sep 2026 10:03:20 +0000
Message-ID: <566475.rc4103425064@nixpkgs.nixlore.dev>
In-Reply-To: <566475.patch.8c5db3b09d29@nixpkgs.nixlore.dev>
References: <566475@nixpkgs.nixlore.dev> <566475.patch.8c5db3b09d29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566475#discussion_r4103425064
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/gramps-webapi/package.nix b/pkgs/by-name/gr/gramps-webapi/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "gramps_webapi" ];
> +
> +  meta = {
> +    description = "RESTful web API for Gramps, the backend of Gramps Web";
> +    homepage = "https://www.grampsweb.org/";
> +    changelog = "https://github.com/gramps-project/gramps-web-api/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/gramps-project/gramps-web-api/releases/tag/${finalAttrs.src.tag}";
```
