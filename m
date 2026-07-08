From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ashpd-demo: refactor meta.homepage
Date: Wed, 08 Jul 2026 12:57:48 +0000
Message-ID: <493982.rc3544104969@nixpkgs.nixlore.dev>
In-Reply-To: <493982.patch.02bcde7aef7e@nixpkgs.nixlore.dev>
References: <493982@nixpkgs.nixlore.dev> <493982.patch.02bcde7aef7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493982#discussion_r3544104969
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/ashpd-demo/package.nix b/pkgs/by-name/as/ashpd-demo/package.nix
> @@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
>    meta = {
>      description = "Tool for playing with XDG desktop portals";
>      mainProgram = "ashpd-demo";
> -    homepage = "https://github.com/bilelmoussaoui/ashpd/tree/master/ashpd-demo";
> +    homepage = "https://github.com/bilelmoussaoui/ashpd/tree/master/demo/client";

```suggestion
    homepage = "https://github.com/bilelmoussaoui/ashpd/tree/main/demo/client";
```
Seems they switched to main
