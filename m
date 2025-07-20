From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scraparr: Init at 2.2.2
Date: Sun, 20 Jul 2025 15:07:22 +0000
Message-ID: <426115.rc2217855611@nixpkgs.nixlore.dev>
In-Reply-To: <426115.patch.9de34a798e8b@nixpkgs.nixlore.dev>
References: <426115@nixpkgs.nixlore.dev> <426115.patch.9de34a798e8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426115#discussion_r2217855611
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scraparr/package.nix b/pkgs/by-name/sc/scraparr/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      from popular Arr applications such as Sonarr, Radarr, Lidarr, and Prowlarr.
> +      It can be used to gather metrics and information about your media libraries
> +      and download activities.
> +    '';
> +    homepage = "https://github.com/thecfu/scraparr";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.unix;
> +    mainProgram = "scraparr"; # This meta attribute is for NixOS modules/users, not for the build process itself.

```suggestion
    mainProgram = "scraparr";
```
