From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazaar: 0.9.1 -> 0.9.9
Date: Wed, 16 Sep 2026 16:47:47 +0000
Message-ID: <563589.rc4028511171@nixpkgs.nixlore.dev>
In-Reply-To: <563589.patch.c33c4d684d4f@nixpkgs.nixlore.dev>
References: <563589@nixpkgs.nixlore.dev> <563589.patch.c33c4d684d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563589#discussion_r4028511171
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazaar/package.nix b/pkgs/by-name/ba/bazaar/package.nix
> @@ -29,12 +31,13 @@
>    md4c,
>    webkitgtk_6_0,
>    libsecret,
> +  systemd,

Pretty sure this could be [systemdLibs](https://search.nixos.org/packages?channel=26.05&query=systemd#show=systemdLibs) to reduce build closure sizes.
