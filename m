From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdrpp: 1.2.1 -> 1.3.0
Date: Tue, 24 Mar 2026 22:58:13 +0000
Message-ID: <503148.rc2984798790@nixpkgs.nixlore.dev>
In-Reply-To: <503148.patch.eb776e66184f@nixpkgs.nixlore.dev>
References: <503148@nixpkgs.nixlore.dev> <503148.patch.eb776e66184f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503148#discussion_r2984798790
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libdlcr/package.nix b/pkgs/by-name/li/libdlcr/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "libdlcr";
> +  version = "0.3.0";
> +
> +  src = fetchzip {
> +    url = "https://dragnlabs.com/host-tools/dlcr_host_v${finalAttrs.version}.zip";
> +    sha256 = "sha256-DOoc02woE10tU+8CDaYC0Xezvma06+UbhVuGFEiG67c=";

```suggestion
    hash = "sha256-DOoc02woE10tU+8CDaYC0Xezvma06+UbhVuGFEiG67c=";
```
