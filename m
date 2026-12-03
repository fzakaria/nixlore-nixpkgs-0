From: "joaosreis" <joaosreis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmod: enable signature inspection
Date: Thu, 03 Dec 2026 13:33:21 +0000
Message-ID: <592642.rc4785430400@nixpkgs.nixlore.dev>
In-Reply-To: <592642.patch.4152e1cb3601@nixpkgs.nixlore.dev>
References: <592642@nixpkgs.nixlore.dev> <592642.patch.4152e1cb3601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592642#discussion_r4785430400
X-GitHub-Login: joaosreis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kmod/default.nix b/pkgs/os-specific/linux/kmod/default.nix
> @@ -14,6 +14,7 @@
>    meson,
>    ninja,
>    zlib,
> +  openssl,

```suggestion
  openssl,
  withOpenssl ? true,
```
