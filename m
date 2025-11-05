From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] toml-test: init at 1.6.0; taplo: add test
Date: Wed, 05 Nov 2025 07:23:19 +0000
Message-ID: <458692.rc2493294935@nixpkgs.nixlore.dev>
In-Reply-To: <458692.patch.e110e409abbb@nixpkgs.nixlore.dev>
References: <458692@nixpkgs.nixlore.dev> <458692.patch.e110e409abbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458692#discussion_r2493294935
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/toml-test/package.nix b/pkgs/by-name/to/toml-test/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-jOFkSEDNvvx8svgyYYpAbveQsclMsQRKJ2ocA6ty1Kw=";
> +  };
> +
> +  vendorHash = "sha256-yt5rwpYzO38wEUhcyG4G367Byek20Uz3u+buAazq/5A=";
> +
> +  meta = {
> +    description = "Language agnostic test suite for TOML parsers ";

```suggestion
    description = "Language agnostic test suite for TOML parsers";
```
