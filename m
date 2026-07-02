From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildOpenSCADPackage: init
Date: Thu, 02 Jul 2026 15:41:55 +0000
Message-ID: <536489.rc3514339174@nixpkgs.nixlore.dev>
In-Reply-To: <536489.rc3511222798@nixpkgs.nixlore.dev>
References: <536489@nixpkgs.nixlore.dev> <536489.rc3511222798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536489#discussion_r3514339174
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/openscad-packages.nix b/pkgs/top-level/openscad-packages.nix
> @@ -0,0 +1,13 @@
> [...]
> +}:
> +
> +lib.makeScope newScope (
> +  self:
> +  lib.recurseIntoAttrs {
> +    inherit openscad buildOpenSCADPackage;
> +  }
> +)

> But openscad itself won't be a part of `openscadPackages`

You already made `openscad` part of `openscadPackages` as far as I'm aware of.
I mean, there are already `openscadPackages.openscad` and `openscadPackages.buildOpenSCADPackage`.
