From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apftool-rs: 0-unstable-2024-01-05 -> 1.2.3
Date: Sat, 16 May 2026 20:46:40 +0000
Message-ID: <518486.rc3253438122@nixpkgs.nixlore.dev>
In-Reply-To: <518486.patch.1843ab145fff@nixpkgs.nixlore.dev>
References: <518486@nixpkgs.nixlore.dev> <518486.patch.1843ab145fff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518486#discussion_r3253438122
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apftool-rs/package.nix b/pkgs/by-name/ap/apftool-rs/package.nix
> @@ -6,16 +6,16 @@
> [...]
> +  version = "1.2.3";
>  
>    src = fetchFromGitHub {
>      owner = "suyulin";
>      repo = "apftool-rs";
> -    rev = "92d8a1b88cb79a53f9e4a70fecee481710d3565b";
> -    hash = "sha256-0+eKxaLKZBRLdydXxUbifFfFncAbthUn7AB8QieWaXM=";
> +    tag = "v1.2.3";

```suggestion
    tag = "v${finalAttrs.version}";
```
