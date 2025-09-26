From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord-rich-presence-plex: init at version 2.16.0
Date: Fri, 26 Sep 2025 08:36:56 +0000
Message-ID: <444191.rc2381392487@nixpkgs.nixlore.dev>
In-Reply-To: <444191.patch.03ffc669d2d0@nixpkgs.nixlore.dev>
References: <444191@nixpkgs.nixlore.dev> <444191.patch.03ffc669d2d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444191#discussion_r2381392487
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/discord-rich-presence-plex/package.nix b/pkgs/by-name/di/discord-rich-presence-plex/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +}:
> +python3Packages.buildPythonApplication rec {
> +  pname = "discord-rich-presence-plex";
> +  version = "2.16.0";
> +  dontBuild = true;
> +  format = "other";
> +  dontUseSetuptoolsBuild = true;
> +  dontUseSetuptoolsCheck = true;

```suggestion
  format = "other";
```
These three should go below `nativeBuildInputs`.
