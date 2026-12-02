From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anthy: 9100h -> 1.0.0.20260213
Date: Wed, 02 Dec 2026 22:12:51 +0000
Message-ID: <549008.rc4776835162@nixpkgs.nixlore.dev>
In-Reply-To: <549008.patch.1765e9152a6b@nixpkgs.nixlore.dev>
References: <549008@nixpkgs.nixlore.dev> <549008.patch.1765e9152a6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549008#discussion_r4776835162
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anthy/package.nix b/pkgs/by-name/an/anthy/package.nix
> @@ -1,39 +1,16 @@
> [...]
> -  '';
> -
> -  outputs = [
> -    "out"
> -    "dev"
> -  ];
> +  version = "1.0.0.20260213";
> +  __stucturedAttrs = true;

```suggestion
  __structuredAttrs = true;
```
