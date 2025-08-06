From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.12.6 -> 0.20.0
Date: Wed, 06 Aug 2025 16:34:40 +0000
Message-ID: <428283.rc2257723323@nixpkgs.nixlore.dev>
In-Reply-To: <428283.patch.5a6811ccfe7b@nixpkgs.nixlore.dev>
References: <428283@nixpkgs.nixlore.dev> <428283.patch.5a6811ccfe7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428283#discussion_r2257723323
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
> @@ -146,7 +126,7 @@ buildNpmPackage {
>    meta = {
>      description = "Full-featured Subsonic/Jellyfin compatible desktop music player";
>      homepage = "https://github.com/jeffvli/feishin";
> -    changelog = "https://github.com/jeffvli/feishin/releases/tag/v${version}";
> +    changelog = "https://github.com/jeffvli/feishin/releases/tag/v0.19.0";

```suggestion
    changelog = "https://github.com/jeffvli/feishin/releases/tag/v${finalAttrs.version}";
```
