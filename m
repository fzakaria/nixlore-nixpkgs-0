From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iortcw: 1.51c -> 1.51d
Date: Thu, 10 Sep 2026 15:43:56 +0000
Message-ID: <518405.rc3980867998@nixpkgs.nixlore.dev>
In-Reply-To: <518405.patch.9f423a6bda4b@nixpkgs.nixlore.dev>
References: <518405@nixpkgs.nixlore.dev> <518405.patch.9f423a6bda4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518405#discussion_r3980867998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/io/iortcw_sp/package.nix b/pkgs/by-name/io/iortcw_sp/package.nix
> @@ -67,17 +79,36 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      done
> +    '';
> +
> +  passthru.executables = [ "iowolfsp" ];
>  
>    meta = {
>      description = "Single player version of game engine for Return to Castle Wolfenstein";
>      homepage = finalAttrs.src.meta.homepage;

```suggestion
    homepage = "https://github.com/iortcw/iortcw";
```
I cannot easily open the variable in my browser
