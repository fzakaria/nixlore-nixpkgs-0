From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfetch: fix meta.changelog
Date: Wed, 11 Feb 2026 17:20:22 +0000
Message-ID: <489393.rc2794522820@nixpkgs.nixlore.dev>
In-Reply-To: <489393.patch.f0bb182294e2@nixpkgs.nixlore.dev>
References: <489393@nixpkgs.nixlore.dev> <489393.patch.f0bb182294e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489393#discussion_r2794522820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdfetch/package.nix b/pkgs/by-name/ne/nerdfetch/package.nix
> @@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>    meta = {
>      description = "POSIX *nix (Linux, macOS, Android, *BSD, etc) fetch script using Nerdfonts";
>      homepage = "https://github.com/ThatOneCalculator/NerdFetch";
> -    changelog = "https://github.com/ThatOneCalculator/NerdFetch/releases/tag/${finalAttrs.version}";
> +    changelog = "https://github.com/ThatOneCalculator/NerdFetch/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/ThatOneCalculator/NerdFetch/releases/tag/${finalAttrs.src.tag}";
```
