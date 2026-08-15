From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltfs: init at 2.4.9.1-10524
Date: Sat, 15 Aug 2026 18:40:02 +0000
Message-ID: <509379.rc3789998618@nixpkgs.nixlore.dev>
In-Reply-To: <509379.patch.517864358cd0@nixpkgs.nixlore.dev>
References: <509379@nixpkgs.nixlore.dev> <509379.patch.517864358cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509379#discussion_r3789998618
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260815184002.RrtvNp9K_Q-SiPfnpY4QEXoAzLGacuVxKnW5jtelXbY@z>

> diff --git a/pkgs/by-name/lt/ltfs/package.nix b/pkgs/by-name/lt/ltfs/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  libtool,
> +  libxml2,
> +  pkg-config,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  version = "2.4.8.4-10522";
> +  pname = "ltfs";

```suggestion
  pname = "ltfs";
  version = "2.4.8.4-10522";
```
