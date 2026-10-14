From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wawa: init at 0.1.0
Date: Wed, 14 Oct 2026 23:20:34 +0000
Message-ID: <543854.rc4277316756@nixpkgs.nixlore.dev>
In-Reply-To: <543854.patch.e60713f31642@nixpkgs.nixlore.dev>
References: <543854@nixpkgs.nixlore.dev> <543854.patch.e60713f31642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543854#discussion_r4277316756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wawa/package.nix b/pkgs/by-name/wa/wawa/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;
> +
> +  src = fetchFromCodeberg {
> +    owner = "sewn";
> +    repo = "wawa";
> +    rev = finalAttrs.version;

```suggestion
    tag = finalAttrs.version;
```
