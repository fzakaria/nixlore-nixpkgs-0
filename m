From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Wed, 06 Aug 2025 14:16:50 +0000
Message-ID: <431307.rc2257336333@nixpkgs.nixlore.dev>
In-Reply-To: <431307.rc2255848455@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev> <431307.rc2255848455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#discussion_r2257336333
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-color-widgets/default.nix b/pkgs/development/libraries/qt-color-widgets/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "qt-color-widgets";
> +  version = "2.2.0";
> +
> +  src = fetchFromGitLab {
> +    repo = "qt-color-widgets";
> +    owner = "mattbas";
> +    rev = "8491078434b24cba295b5e41cc0d2a94c7049a5b";

Ah, it's the 2 month old one. In this case, use `-unstable-` format:
```nix
  version = "2.2.0-unstable-2025-05-26";
```
