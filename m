From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evcxr: added Maintainer, __structuredAttrs, strictDeps,functional jupyter-kernel
Date: Mon, 11 Aug 2025 11:50:14 +0000
Message-ID: <432632.rc2266469050@nixpkgs.nixlore.dev>
In-Reply-To: <432632@nixpkgs.nixlore.dev>
References: <432632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432632#discussion_r2266469050
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ev/evcxr-jupyter/package.nix b/pkgs/by-name/ev/evcxr-jupyter/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +      [ darwin.apple_sdk.frameworks.Security ]
> +    else if lib.hasAttr "libs" darwin then
> +      [ darwin.libs.Security ]
> +    else if lib.hasAttr "Security" darwin then
> +      [ darwin.Security ]
> +    else
> +      [ ]
> +  );

I believe this is no longer needed.
