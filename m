From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proton-ge-bin: GE-Proton11-3 -> GE-Proton11-5, add support for aarch64-linux
Date: Sun, 30 Aug 2026 08:00:42 +0000
Message-ID: <551916.rc3888821544@nixpkgs.nixlore.dev>
In-Reply-To: <551916.patch.ed8b6226df40@nixpkgs.nixlore.dev>
References: <551916@nixpkgs.nixlore.dev> <551916.patch.ed8b6226df40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551916#discussion_r3888821544
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
> @@ -42,7 +45,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>    preFixup = ''
>      substituteInPlace "$steamcompattool/compatibilitytool.vdf" \
> -      --replace-fail "${finalAttrs.version}" "${steamDisplayName}"
> +      --replace-fail "$toolName" "${finalAttrs.steamDisplayName}"

nit: same thing different way :D

```suggestion
      --replace-fail "$toolName" "$steamDisplayName"
```
