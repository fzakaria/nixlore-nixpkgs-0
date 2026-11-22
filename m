From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-scene-as-transition: 1.1.1 -> 1.3.1; modernise
Date: Sun, 22 Nov 2026 13:07:11 +0000
Message-ID: <591724.rc4658224864@nixpkgs.nixlore.dev>
In-Reply-To: <591724.patch.3ce1322ce594@nixpkgs.nixlore.dev>
References: <591724@nixpkgs.nixlore.dev> <591724.patch.3ce1322ce594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591724#discussion_r4658224864
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261122130711.UUWyXTw1sWiyogEh6oA-meni8mLF8Wk_y0sVPiJJ0rY@z>

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix
> @@ -4,17 +4,18 @@
> [...]
>    src = fetchFromGitHub {
> -    owner = "andilippi";
> -    repo = "obs-scene-as-transition";
> -    rev = "v${version}";
> -    hash = "sha256-qeiJR68MqvhpzvY7yNnR6w77SvavlZTdbnGBWrd7iZM=";
> +    owner = "StreamUPTips";
> +    repo = "obs-streamup-scene-as-transition";
> +    rev = "${version}";

```suggestion
    tag = "${version}";
```
If we're going to modernize :)
