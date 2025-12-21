From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifm: 2015-11-08 -> 5.5
Date: Sun, 21 Dec 2025 14:44:29 +0000
Message-ID: <472869.rc2637868786@nixpkgs.nixlore.dev>
In-Reply-To: <472869.patch.18f3b4922d3c@nixpkgs.nixlore.dev>
References: <472869@nixpkgs.nixlore.dev> <472869.patch.18f3b4922d3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472869#discussion_r2637868786
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/if/ifm/package.nix b/pkgs/by-name/if/ifm/package.nix
> @@ -1,29 +1,33 @@
> [...]
> -  src = fetchzip {
> -    url = "https://bitbucket.org/zondo/ifm/get/dca0774e4d3a.zip";
> -    sha256 = "14af21qjd5jvsscm6vxpsdrnipdr33g6niagzmykrhyfhwcbjahi";
> +  src = fetchFromSourcehut {
> +    owner = "~zondo";
> +    repo = "ifm";
> +    tag = finalAttrs.version;
> +    sha256 = "sha256-RA0F8hccVJTq/F4l27CwhxynTqVuLJaYBiUfd/UfvPc=";

```suggestion
    hash = "sha256-RA0F8hccVJTq/F4l27CwhxynTqVuLJaYBiUfd/UfvPc=";
```

Please avoid using `sha256`, especially with a SRI hash.
