From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hotcrp: init at 3.1
Date: Thu, 11 Dec 2025 20:21:03 +0000
Message-ID: <469672.rc2611950832@nixpkgs.nixlore.dev>
In-Reply-To: <469672.patch.854ea24955fa@nixpkgs.nixlore.dev>
References: <469672@nixpkgs.nixlore.dev> <469672.patch.854ea24955fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469672#discussion_r2611950832
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hotcrp/package.nix b/pkgs/by-name/ho/hotcrp/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Conference review software";
> +    homepage = "https://read.seas.harvard.edu/~kohler/hotcrp/";
> +    downloadPage = "https://github.com/kohler/hotcrp";
> +    changelog = "https://github.com/kohler/hotcrp/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;

```suggestion
    license = lib.licenses.free; # MIT-like custom license
```

I'm not sure we should fully qualify this as MIT, the license also includes this condition:

> The names and trademarks of copyright holders may not be used in
> advertising or publicity pertaining to the software without specific
> prior permission. Title to copyright in this software and any associated
> documentation will at all times remain with the copyright holders.
