From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assetripper: init at 1.3.0
Date: Wed, 23 Jul 2025 06:03:15 +0000
Message-ID: <427561.rc2224478501@nixpkgs.nixlore.dev>
In-Reply-To: <427561.patch.3090213d52ff@nixpkgs.nixlore.dev>
References: <427561@nixpkgs.nixlore.dev> <427561.patch.3090213d52ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427561#discussion_r2224478501
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/assetripper/package.nix b/pkgs/by-name/as/assetripper/package.nix
> @@ -0,0 +1,74 @@
> [...]
> +    owner = "AssetRipper";
> +    repo = "AssetRipper";
> +    tag = finalAttrs.version;
> +    hash = "sha256-ixXWbygFhvOjld+YRLIhkO3cgDNkQsbivri2pjU4rgM=";
> +  };
> +
> +  buildInputs = [
> +    dbus.lib

```suggestion
    dbus
```
This one's not necessary
