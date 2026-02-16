From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] myman: init at 0.7.0
Date: Mon, 16 Feb 2026 14:12:11 +0000
Message-ID: <490057.rc2812629345@nixpkgs.nixlore.dev>
In-Reply-To: <490057.patch.0b8ac84783e6@nixpkgs.nixlore.dev>
References: <490057@nixpkgs.nixlore.dev> <490057.patch.0b8ac84783e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490057#discussion_r2812629345
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/myman/package.nix b/pkgs/by-name/my/myman/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  version = "0.7.0";
> +
> +  src = fetchurl {
> +    url = "https://sourceforge.net/projects/${finalAttrs.pname}/files/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
> +    sha512 = "7a5268fa9a9275c8d46b57cf714e889c221581a5cbe19b388e6a6023667f9941f764af6be47fbf1f11a430f149fbf6a7a0bb5be2dd92b16c07020f9de8fc98b6";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];

This is unused.

```suggestion
```
