From: "Superredstone" <Superredstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Thu, 12 Mar 2026 06:38:33 +0000
Message-ID: <486412.rc2922603128@nixpkgs.nixlore.dev>
In-Reply-To: <486412.rc2913919037@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev> <486412.rc2913919037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#discussion_r2922603128
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotiflac/package.nix b/pkgs/by-name/sp/spotiflac/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    copyDesktopItems
> +    pnpmConfigHook
> +    pnpm_10
> +    wails
> +    makeWrapper
> +    wrapGAppsHook3

```nix
  dontWrapGApps = true;


  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
```

Is this correct?
