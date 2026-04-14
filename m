From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re-intentbuilderc: init at 1.0.1
Date: Tue, 14 Apr 2026 15:12:52 +0000
Message-ID: <509997.rc3080506607@nixpkgs.nixlore.dev>
In-Reply-To: <509997.patch.31260c5652a9@nixpkgs.nixlore.dev>
References: <509997@nixpkgs.nixlore.dev> <509997.patch.31260c5652a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509997#discussion_r3080506607
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/re-intentbuilderc/package.nix b/pkgs/by-name/re/re-intentbuilderc/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-c2dQoLfaJul00vbj6cWj+sQi/GLZef8JkpZuPFlqKzI=";
> +
> +  meta = {
> +    mainProgram = "intentbuilderc";
> +    description = "Open reimplementation of Apple's intentbuilderc";
> +    homepage = "https://codeberg.com/viraptor/re-intentbuilderc";

I don't think this is the correct url.

```suggestion
    homepage = "https://codeberg.org/viraptor/re-intentbuilderc";
```
