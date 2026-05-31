From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: Prepare late-stage packages for cross-compilation
Date: Sun, 31 May 2026 13:38:26 +0000
Message-ID: <507836.rc3330292893@nixpkgs.nixlore.dev>
In-Reply-To: <507836.rc3330124398@nixpkgs.nixlore.dev>
References: <507836@nixpkgs.nixlore.dev> <507836.rc3330124398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507836#discussion_r3330292893
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gzip/static.nix
> @@ -5,7 +5,7 @@
>    fetchurl,
>    bash,
>    gcc,
> -  musl,
> +  libc,

Yes, also a premature change. I must have made a mistake when splitting out from the larger PR. I'll push an update soon.
