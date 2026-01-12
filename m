From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betteralign: init at 0.8.3
Date: Mon, 12 Jan 2026 15:05:52 +0000
Message-ID: <469257.rc2682672851@nixpkgs.nixlore.dev>
In-Reply-To: <469257.patch.43d995beccc9@nixpkgs.nixlore.dev>
References: <469257@nixpkgs.nixlore.dev> <469257.patch.43d995beccc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469257#discussion_r2682672851
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/betteralign/package.nix b/pkgs/by-name/be/betteralign/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  vendorHash = "sha256-9jhlshLzS+fNri8eax8SrX1X0KqzQ4clgSyVgXqcx04=";
> +
> +  env.CGO_ENABLED = 0;
> +
> +  ldflags = [
> +    "-s -w"
> +    "-X main.Version=${version}"

```suggestion
    "-X main.Version=${finalAttrs.version}"
```
