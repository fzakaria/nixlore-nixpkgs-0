From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obsidian: pin electron to 39; add prince213 as maintainer
Date: Sat, 18 Apr 2026 09:15:46 +0000
Message-ID: <510075.rc3104921681@nixpkgs.nixlore.dev>
In-Reply-To: <510075.rc3104677719@nixpkgs.nixlore.dev>
References: <510075@nixpkgs.nixlore.dev> <510075.rc3104677719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510075#discussion_r3104921681
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
> @@ -3,7 +3,7 @@
>    fetchurl,
>    lib,
>    makeWrapper,
> -  electron,
> +  electron_39, # https://github.com/NixOS/nixpkgs/pull/510075

On the other hand I'd suggest saying something like:

```suggestion
  electron_39, # as in upstream bundle
```

So it's more obvious as to why we aren't using the latest version.
