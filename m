From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-packages-bulk-updater: init at 0.1.0
Date: Mon, 23 Feb 2026 21:32:11 +0000
Message-ID: <493379.rc2843189808@nixpkgs.nixlore.dev>
In-Reply-To: <493379.patch.02c48cf28117@nixpkgs.nixlore.dev>
References: <493379@nixpkgs.nixlore.dev> <493379.patch.02c48cf28117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493379#discussion_r2843189808
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-packages-bulk-updater/package.nix b/pkgs/by-name/co/cosmic-packages-bulk-updater/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  meta = {
> +    description = ''
> +      A package to auto-upgrade all COSMIC packages maintained by the nixpkgs COSMIC team.
> +      **PLEASE DO NOT INSTALL THIS**
> +    '';
> +    license = lib.licenses.mit;
> +    teams = [ lib.teams.cosmic ];
> +    platforms = lib.platforms.linux;

```suggestion
    platforms = [ ];
```

Pretty sure this means the package can't be installed, but the `updateScript` still exists.
