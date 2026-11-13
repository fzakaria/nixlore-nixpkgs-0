From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] genoffice: init at 0.12.29
Date: Fri, 13 Nov 2026 15:41:22 +0000
Message-ID: <578113.rc4565398019@nixpkgs.nixlore.dev>
In-Reply-To: <578113.patch.a21756b1c24f@nixpkgs.nixlore.dev>
References: <578113@nixpkgs.nixlore.dev> <578113.patch.a21756b1c24f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578113#discussion_r4565398019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/genoffice/package.nix b/pkgs/by-name/ge/genoffice/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +  nodejs = nodejs_22;
> +  npmDepsHash = "sha256-M3RiWGnEByNwaRO4nxNEs57/FM3Fbu+LnUnH46bv0xg=";
> +
> +  src = fetchFromGitHub {
> +    owner = "genspark-ai";
> +    repo = "genoffice";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-OxZxMH/mHNkJ8Fp2yCqraYRUz7QrJzuIZTjHhUpLFgc=";

```suggestion
    hash = "sha256-X2HdpRHQlqEo9v5ZEYSSungerr/uSqZPhbEYQG477e0=";
```
