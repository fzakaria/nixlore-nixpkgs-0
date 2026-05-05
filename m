From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.age: 1.6.0 -> 1.7.0
Date: Tue, 05 May 2026 15:28:38 +0000
Message-ID: <516900.rc3189656251@nixpkgs.nixlore.dev>
In-Reply-To: <516900.patch.c61954199e3e@nixpkgs.nixlore.dev>
References: <516900@nixpkgs.nixlore.dev> <516900.patch.c61954199e3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516900#discussion_r3189656251
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/age.nix b/pkgs/servers/sql/postgresql/ext/age.nix
> @@ -11,9 +11,8 @@
>  
>  let
>    hashes = {
> -    # Issue tracking PostgreSQL 18 support: https://github.com/apache/age/issues/2164
> -    # "18" = "";
> -    "17" = "sha256-gqoAhVqQaDhe5CIcTc//1HonQLP1zoBIGuCQuXsJy+A=";
> +    "18" = "sha256-Hqjg62YLTLEa6wRA5S4MAIED7Hobtiih4E55cSzVTqE";
> +    "17" = "sha256-azniOvaX+ceAbKdsjRJH4wkbtSIMjVY0wii/PB+OGIw=";

I get a different hash for v17:


```suggestion
    "17" = "sha256-hAjhNj/benwZbbuxDl9RSjwWRai9CUozbEN6ecPKoFE=";
```
