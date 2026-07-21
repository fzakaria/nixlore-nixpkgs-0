From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ettercap: 0.8.4 release
Date: Tue, 21 Jul 2026 17:39:38 +0000
Message-ID: <492005.rc3624359185@nixpkgs.nixlore.dev>
In-Reply-To: <492005.patch.af990ed1f042@nixpkgs.nixlore.dev>
References: <492005@nixpkgs.nixlore.dev> <492005.patch.af990ed1f042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492005#discussion_r3624359185
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ettercap/package.nix b/pkgs/by-name/et/ettercap/package.nix
> @@ -19,17 +19,18 @@
> [...]
> -  version = "0.8.4-unstable-2025-07-16";
> +  version = "0.8.4";
>  
>    src = fetchFromGitHub {
>      owner = "Ettercap";
>      repo = "ettercap";
> -    rev = "26ef2d2e1432b866460f9c4ddf9e4dce3db1a5ab";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
Preferably use `tag` instead of `rev` when using a tag. :)
