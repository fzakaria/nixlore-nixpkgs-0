From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: fix licenses
Date: Mon, 04 May 2026 04:05:37 +0000
Message-ID: <516219.rc3179337647@nixpkgs.nixlore.dev>
In-Reply-To: <516219.patch.0c6a7eded1ab@nixpkgs.nixlore.dev>
References: <516219@nixpkgs.nixlore.dev> <516219.patch.0c6a7eded1ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516219#discussion_r3179337647
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qb/qbittorrent/package.nix b/pkgs/by-name/qb/qbittorrent/package.nix
> @@ -85,8 +85,8 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://www.qbittorrent.org";
>      changelog = "https://github.com/qbittorrent/qBittorrent/blob/release-${finalAttrs.version}/Changelog";
>      license = with lib.licenses; [

```suggestion
    license = with lib.licenses; AND [
```

not too familiar with SPDX though, not sure if `AND` is the correct operator when it's different bits of the code.
