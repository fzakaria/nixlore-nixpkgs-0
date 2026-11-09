From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epubcheck: 5.3.0 -> 5.4.0
Date: Mon, 09 Nov 2026 02:57:07 +0000
Message-ID: <563517.rc4509063010@nixpkgs.nixlore.dev>
In-Reply-To: <563517.patch.67dbb986c286@nixpkgs.nixlore.dev>
References: <563517@nixpkgs.nixlore.dev> <563517.patch.67dbb986c286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563517#discussion_r4509063010
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ep/epubcheck/package.nix b/pkgs/by-name/ep/epubcheck/package.nix
> @@ -8,11 +8,11 @@
> [...]
>    pname = "epubcheck";
> -  version = "5.3.0";
> +  version = "5.4.0";
>  
>    src = fetchzip {
>      url = "https://github.com/w3c/epubcheck/releases/download/v${finalAttrs.version}/epubcheck-${finalAttrs.version}.zip";
> -    sha256 = "sha256-wROsu/s0EuNQQsbMtxWVIwDZvDozBk/kfwxhivCIRAo=";
> +    sha256 = "sha256-ZMxtRStoTrxg7+19rfTUjflR4alGQnFL/A9afbWNN3g=";

Wrong hash: use sha256-HBPuuR+W31HEKzq4i26vOmAmwQOwMYefX2MvikdiAtQ= (release zip changed after the PR).
