From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crosstool-ng: init at 1.28.0
Date: Tue, 13 Oct 2026 15:33:37 +0000
Message-ID: <473480.rc4260687958@nixpkgs.nixlore.dev>
In-Reply-To: <473480.patch.0a8f90efb2a3@nixpkgs.nixlore.dev>
References: <473480@nixpkgs.nixlore.dev> <473480.patch.0a8f90efb2a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473480#discussion_r4260687958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crosstool-ng/package.nix b/pkgs/by-name/cr/crosstool-ng/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +    autoconf
> +    automake
> +    bison
> +    flex
> +    help2man
> +    libtool
> +    makeWrapper
> +    texinfo

```suggestion
    autoreconfHook
    bison
    flex
    help2man
    makeWrapper
    texinfo
```
