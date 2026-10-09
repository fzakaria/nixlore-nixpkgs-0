From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypseus-singe: 2.12.0 -> 3.0.2
Date: Fri, 09 Oct 2026 20:44:43 +0000
Message-ID: <553156.rc4234398024@nixpkgs.nixlore.dev>
In-Reply-To: <553156.patch.fa7956b57c9c@nixpkgs.nixlore.dev>
References: <553156@nixpkgs.nixlore.dev> <553156.patch.fa7956b57c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553156#discussion_r4234398024
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hypseus-singe/package.nix b/pkgs/by-name/hy/hypseus-singe/package.nix
> @@ -8,29 +8,31 @@
> [...]
> +  version = "3.0.1";
>  
>    src = fetchFromGitHub {
>      owner = "DirtBagXon";
>      repo = "hypseus-singe";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-H9ogg01Szp5ab8reFnL108QhnkqkHdBFZo6YziNMzms=";
> +    hash = "sha256-IRM64kLE13a84l9q+kUtVjqu3oBAo5/9GPqvCJgQ5uA=";

```suggestion
    hash = "sha256-FSG7W/7E64+TpXMSeVtv5OdfcAiz1khH2wP5OyZNQVk=";
```
