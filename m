From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portunus: 2.1.4 -> 2.2.0
Date: Sun, 01 Mar 2026 03:54:28 +0000
Message-ID: <492529.rc2868364596@nixpkgs.nixlore.dev>
In-Reply-To: <492529.patch.b68e86b90869@nixpkgs.nixlore.dev>
References: <492529@nixpkgs.nixlore.dev> <492529.patch.b68e86b90869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492529#discussion_r2868364596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portunus/package.nix b/pkgs/by-name/po/portunus/package.nix
> @@ -8,13 +8,13 @@
> [...]
>    pname = "portunus";
> -  version = "2.1.4";
> +  version = "2.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "majewsky";
>      repo = "portunus";
>      rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
