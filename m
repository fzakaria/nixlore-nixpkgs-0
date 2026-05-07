From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] plover-lapwing-aio: init at 1.5.0
Date: Thu, 07 May 2026 14:17:14 +0000
Message-ID: <517588.rc3202110306@nixpkgs.nixlore.dev>
In-Reply-To: <517588.rc3201437779@nixpkgs.nixlore.dev>
References: <517588@nixpkgs.nixlore.dev> <517588.rc3201437779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517588#discussion_r3202110306
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plover-dict-commands/default.nix b/pkgs/development/python-modules/plover-dict-commands/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +              previousAttrs.urls
> +              ++ (map (
> +                url: "${dirOf url}/${lib.replaceString pname underscoredPname (baseNameOf url)}"
> +              ) previousAttrs.urls)
> +            else
> +              previousAttrs.urls;
> +        }
> +      );

The version information in the GitHub repository is inconsistent, which is why I eventually resorted to the PyPI source distribution.

> If there isn't, again, sourceProvenance needs updating.

Isn't the source type of `sdist` still [`lib.sourceTypes.fromSource`](https://ryantm.github.io/nixpkgs/stdenv/meta/#lib.sourceTypes.fromSource)?
