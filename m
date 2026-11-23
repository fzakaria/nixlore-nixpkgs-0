From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-scene-as-transition: 1.1.1 -> 1.3.1; modernise
Date: Mon, 23 Nov 2026 05:28:25 +0000
Message-ID: <591724.rc4662121791@nixpkgs.nixlore.dev>
In-Reply-To: <591724.patch.3ce1322ce594@nixpkgs.nixlore.dev>
References: <591724@nixpkgs.nixlore.dev> <591724.patch.3ce1322ce594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591724#discussion_r4662121791
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123052825.mCDQyqWspaV3nDbOZJznnHBsORwQzh1AIKpXS2pbjqM@z>

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix
> @@ -24,9 +25,11 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = {
>      description = "OBS Studio plugin that will allow you to use a Scene as a transition";
> -    homepage = "https://github.com/andilippi/obs-scene-as-transition";
> +    homepage = "https://https://github.com/StreamUPTips/obs-streamup-scene-as-transition";

```suggestion
    homepage = "https://github.com/StreamUPTips/obs-streamup-scene-as-transition";
```
