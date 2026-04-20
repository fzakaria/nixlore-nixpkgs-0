From: "sotormd" <sotormd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kloak: init at 0.7.8-1
Date: Mon, 20 Apr 2026 13:09:40 +0000
Message-ID: <507060.rc3110854347@nixpkgs.nixlore.dev>
In-Reply-To: <507060.rc3110696438@nixpkgs.nixlore.dev>
References: <507060@nixpkgs.nixlore.dev> <507060.rc3110696438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507060#discussion_r3110854347
X-GitHub-Login: sotormd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kl/kloak/package.nix b/pkgs/by-name/kl/kloak/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  ];
> +
> +  patches = [
> +    # patch kloak for wlroots environments that error on 0 dimension without anchors
> +    # upstream issue: https://github.com/Whonix/kloak/issues/13
> +    (fetchpatch2 {
> +      name = "fix-wlroots-anchor-runtime-error.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/Whonix/kloak/pull/14.patch?full_index=1";

Thank you, I've updated this!
