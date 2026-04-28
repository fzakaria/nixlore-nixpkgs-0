From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gst_all_1.gst-*: 1.26.11 -> 1.28.4
Date: Tue, 28 Apr 2026 15:06:06 +0000
Message-ID: <514056.rc3155156357@nixpkgs.nixlore.dev>
In-Reply-To: <514056.patch.8e7dcb86111d@nixpkgs.nixlore.dev>
References: <514056@nixpkgs.nixlore.dev> <514056.patch.8e7dcb86111d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514056#discussion_r3155156357
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orc/package.nix b/pkgs/by-name/or/orc/package.nix
> @@ -4,10 +4,8 @@
> [...]
>    meson,
>    ninja,
> -  file,
> -  docbook-xsl-nons,
> -  gtk-doc ? null,
> -  buildDevDoc ? gtk-doc != null,
> +  hotdoc ? null,
> +  buildDevDoc ? hotdoc != null,

```suggestion
  hotdoc,
  buildDevDoc ? true,
```
