From: "eleinah" <eleinah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] bitwig-studio-beta: init at 6.2 Beta 1
Date: Thu, 10 Dec 2026 21:31:43 +0000
Message-ID: <600436.rc4879543271@nixpkgs.nixlore.dev>
In-Reply-To: <600436.patch.e1c1204047e7@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev> <600436.patch.e1c1204047e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436#discussion_r4879543271
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210213143.B7Lgu_AdKH821LrUZEM3DinPU8Ssc3JE7RuxsEkquBw@z>

> diff --git a/pkgs/by-name/bi/bitwig-studio-beta/package.nix b/pkgs/by-name/bi/bitwig-studio-beta/package.nix
> @@ -0,0 +1,206 @@
> [...]
> +  xcb-imdkit,
> +  zlib,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  __structuredAttrs = true;
> +  pname = "bitwig-studio-beta";
> +  version = "6.2%20Beta%201";

```suggestion
  version = "6.2-beta1";
```
