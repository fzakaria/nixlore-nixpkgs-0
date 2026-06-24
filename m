From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: avoid references to original version
Date: Wed, 24 Jun 2026 08:44:55 +0000
Message-ID: <518279.rc3465742787@nixpkgs.nixlore.dev>
In-Reply-To: <518279.patch.ae6601a6c33f@nixpkgs.nixlore.dev>
References: <518279@nixpkgs.nixlore.dev> <518279.patch.ae6601a6c33f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518279#discussion_r3465742787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
> @@ -204,7 +204,7 @@ stdenv.mkDerivation {
>        ln -s "$out/bin/chromium" "$out/bin/chromium-browser"
>  
>        mkdir -p "$out/share"
> -      for f in '${chromium.browser}'/share/*; do
> +      for f in '${chromiumWV}'/share/*; do # hello emacs */

```suggestion
      for f in '${chromiumWV}'/share/*; do
```
or do I misunderstand for what this was for?
