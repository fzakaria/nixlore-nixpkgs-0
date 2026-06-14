From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] albyhub: 1.22.2 -> 1.23.0
Date: Sun, 14 Jun 2026 00:27:27 +0000
Message-ID: <531083.rc3408803615@nixpkgs.nixlore.dev>
In-Reply-To: <531083.patch.f77a26049320@nixpkgs.nixlore.dev>
References: <531083@nixpkgs.nixlore.dev> <531083.patch.f77a26049320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531083#discussion_r3408803615
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/albyhub/package.nix b/pkgs/by-name/al/albyhub/package.nix
> @@ -21,18 +23,25 @@ in
> [...]
>      repo = "hub";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-xP/J9zdh4sZ1x+JUpOf12ft8f2II2Mn1Q7/gnMuFzy8=";
> +    hash = "sha256-1mdpsctrQN012+HAWSgorzlN2UBA5D4+sZIIVYCq8k8=";
>    };
>  
> -  vendorHash = "sha256-nzdHXY14o4D8NrcXu2JvDagvIfemfVAaGU3IDifhyW0=";
> +  vendorHash = "sha256-bkMcHAG14jZgMB5U1O6R3jmwXHvEvKDrhpde5m6yi4g=";

Please re-verify the hash, but I get the below one:

```suggestion
  vendorHash = "sha256-xQkQIWBrbrXzU9/5BMD3/+KKR847gh4XQrwj/CDoml0=";
```
