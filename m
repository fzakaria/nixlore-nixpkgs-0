From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/nixos: fix postgres version in manual text
Date: Thu, 10 Dec 2026 20:35:27 +0000
Message-ID: <597648.rc4878840615@nixpkgs.nixlore.dev>
In-Reply-To: <597648.patch.7d96a07ed00c@nixpkgs.nixlore.dev>
References: <597648@nixpkgs.nixlore.dev> <597648.patch.7d96a07ed00c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597648#discussion_r4878840615
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/config-file.section.md b/nixos/doc/manual/configuration/config-file.section.md
> @@ -189,6 +189,6 @@ Packages
>      ```
>  
>      The latter option definition changes the default PostgreSQL package
> -    used by NixOS's PostgreSQL service to 14.x. For more information on
> +    used by NixOS's PostgreSQL service to 18.x. For more information on

Optional suggestion for improvement while at it:

This sentence reads very confusing to me in the first place. How about something like:

```suggestion
    The latter option definition changes the package used by NixOS's
    PostgreSQL service from the default PostgreSQL package to 18.x.
    For more information on
```
