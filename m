From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pocketcdg: init at 0-unstable-2026-04-20
Date: Fri, 13 Nov 2026 04:26:59 +0000
Message-ID: <524941.rc4559648753@nixpkgs.nixlore.dev>
In-Reply-To: <524941.patch.9ccffdf1541a@nixpkgs.nixlore.dev>
References: <524941@nixpkgs.nixlore.dev> <524941.patch.9ccffdf1541a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524941#discussion_r4559648753
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/libretro/cores/pocketcdg.nix b/pkgs/applications/emulators/libretro/cores/pocketcdg.nix
> @@ -0,0 +1,24 @@
> +{
> +  lib,
> +  fetchFromGitHub,
> +  mkLibretroCore,
> +}:
> +mkLibretroCore {
> +  core = "pocketcdg";
> +  version = "0-unstalble-2026-04-20";

```suggestion
  version = "0-unstable-2026-04-20";
```
