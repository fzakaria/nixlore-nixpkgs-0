From: "MacaylaMarvelous81" <MacaylaMarvelous81@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fire-alpaca: init at 2.16.3
Date: Fri, 03 Jul 2026 05:13:17 +0000
Message-ID: <533820.rc3517599802@nixpkgs.nixlore.dev>
In-Reply-To: <533820.patch.887786d0406e@nixpkgs.nixlore.dev>
References: <533820@nixpkgs.nixlore.dev> <533820.patch.887786d0406e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533820#discussion_r3517599802
X-GitHub-Login: MacaylaMarvelous81
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fire-alpaca/package.nix b/pkgs/by-name/fi/fire-alpaca/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +      mkdir --parents "$out"/Applications
> +      cp --recursive FireAlpaca.app "$_"
> +
> +      runHook postInstall
> +    '';
> +  }
> +else if stdenvNoCC.hostPlatform.system == "x86_64-linux" then

```suggestion
else if stdenvNoCC.hostPlatform.isLinux then
```
This can be used for Linux platforms.
