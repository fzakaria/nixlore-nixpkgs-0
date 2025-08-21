From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: support wlr by default
Date: Thu, 21 Aug 2025 21:54:18 +0000
Message-ID: <435571.rc2292218768@nixpkgs.nixlore.dev>
In-Reply-To: <435571.rc2292077868@nixpkgs.nixlore.dev>
References: <435571@nixpkgs.nixlore.dev> <435571.rc2292077868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435571#discussion_r2292218768
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flameshot/package.nix b/pkgs/by-name/fl/flameshot/package.nix
> @@ -10,7 +10,7 @@
>    makeBinaryWrapper,
>    kdsingleapplication,
>    nix-update-script,
> -  enableWlrSupport ? false,
> +  enableWlrSupport ? !stdenv.hostPlatform.isDarwin,

I just mirrored the assertion. And flameshot is only on linux or darwin.
