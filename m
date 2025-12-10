From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firefox: make variant librewolf
Date: Wed, 10 Dec 2025 00:40:15 +0000
Message-ID: <467398.rc2604804217@nixpkgs.nixlore.dev>
In-Reply-To: <467398.patch.f0463bb00886@nixpkgs.nixlore.dev>
References: <467398@nixpkgs.nixlore.dev> <467398.patch.f0463bb00886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467398#discussion_r2604804217
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox/firefox.nix b/nixos/modules/programs/firefox/firefox.nix
> @@ -0,0 +1,52 @@
> +{
> +  mkFirefoxBaseModule,
> +}:

```suggestion
mkFirefoxBaseModule:
```
Probably no need to make this an attrset since we're just passing a single value.

Also, this is a really nice way to do the imports! I'll probably incorporate this into the K3s/RKE2 modules at some point, it's much cleaner than specifying config/lib/etc manually.
