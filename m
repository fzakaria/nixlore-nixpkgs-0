From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] knossosnet: 1.3.1 -> 1.3.2, modernize
Date: Sat, 21 Feb 2026 15:19:07 +0000
Message-ID: <489579.rc2836272505@nixpkgs.nixlore.dev>
In-Reply-To: <489579.patch.37059b8e14e5@nixpkgs.nixlore.dev>
References: <489579@nixpkgs.nixlore.dev> <489579.patch.37059b8e14e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489579#discussion_r2836272505
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knossosnet/package.nix b/pkgs/by-name/kn/knossosnet/package.nix
> @@ -44,11 +50,14 @@ buildDotnetModule rec {
>      install -Dm644 $src/packaging/linux/knossos-512.png $out/share/icons/hicolor/512x512/apps/knossos.png
>    '';
>  
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = {
> -    homepage = "https://github.com/KnossosNET/Knossos.NET";
>      description = "Multi-platform launcher for Freespace 2 Open";

```suggestion
    changelog = "https://github.com/KnossosNET/Knossos.NET/releases/tag/v${version}";
    description = "Multi-platform launcher for Freespace 2 Open";
```
