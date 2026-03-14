From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfetch: 8.5.1 -> 8.5.3
Date: Sat, 14 Mar 2026 10:59:08 +0000
Message-ID: <499709.rc2935119921@nixpkgs.nixlore.dev>
In-Reply-To: <499709.patch.d7c9f380b8e8@nixpkgs.nixlore.dev>
References: <499709@nixpkgs.nixlore.dev> <499709.patch.d7c9f380b8e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499709#discussion_r2935119921
X-GitHub-Login: fabaff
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
