From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rauthy: 0.36.2 -> 0.37.1
Date: Thu, 22 Oct 2026 21:36:19 +0000
Message-ID: <562580.rc4353792420@nixpkgs.nixlore.dev>
In-Reply-To: <562580.patch.43f4b34b4150@nixpkgs.nixlore.dev>
References: <562580@nixpkgs.nixlore.dev> <562580.patch.43f4b34b4150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562580#discussion_r4353792420
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rauthy/package.nix b/pkgs/by-name/ra/rauthy/package.nix
> @@ -1,27 +1,28 @@
> [...]
> +  version = "0.37.1";
>  
>    src = fetchFromGitHub {
>      owner = "sebadob";
>      repo = "rauthy";
> -    tag = "v${finalAttrs.version}";
> -    hash = "sha256-G+7fCkG1omdFgbmZDYGPiQTWCvcHtui+Fv0dXXzuJ08=";
> +    rev = "v${finalAttrs.version}";

Don't change this.
