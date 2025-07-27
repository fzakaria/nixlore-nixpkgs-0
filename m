From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmrig: patch modprobe path
Date: Sun, 27 Jul 2025 08:29:24 +0000
Message-ID: <428770.rc2233864090@nixpkgs.nixlore.dev>
In-Reply-To: <428770.patch.a2da4cab4b59@nixpkgs.nixlore.dev>
References: <428770@nixpkgs.nixlore.dev> <428770.patch.a2da4cab4b59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428770#discussion_r2233864090
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmrig/package.nix b/pkgs/by-name/xm/xmrig/package.nix
> @@ -40,6 +43,7 @@ stdenv.mkDerivation rec {
>      libmicrohttpd
>      openssl
>      hwloc
> +    kmod

```suggestion
```

no need to
