From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pybase62: 0.5.0 -> 1.0.0
Date: Mon, 29 Jun 2026 02:16:57 +0000
Message-ID: <535952.rc3488990892@nixpkgs.nixlore.dev>
In-Reply-To: <535952.patch.dd8271827099@nixpkgs.nixlore.dev>
References: <535952@nixpkgs.nixlore.dev> <535952.patch.dd8271827099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535952#discussion_r3488990892
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pybase62/default.nix b/pkgs/development/python-modules/pybase62/default.nix
> @@ -9,15 +9,15 @@
> [...]
>    __structuredAttrs = true;
>  
>    src = fetchFromGitHub {
>      owner = "suminb";
>      repo = "base62";
> -    tag = finalAttrs.version;
> +    tag = "v${finalAttrs.version}";
>      hash = "sha256-/H16MT3mKCdXItoeOn1LWTHlgWmtwJdQHUaCp18eMz0=";

Please update the hash. (discovered in https://github.com/NixOS/nixpkgs/pull/532778)
