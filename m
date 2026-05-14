From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gothub: init at 0-unstable-2026-10-14
Date: Thu, 14 May 2026 14:28:40 +0000
Message-ID: <520005.rc3242038412@nixpkgs.nixlore.dev>
In-Reply-To: <520005.patch.b7fa0283865b@nixpkgs.nixlore.dev>
References: <520005@nixpkgs.nixlore.dev> <520005.patch.b7fa0283865b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520005#discussion_r3242038412
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gothub/package.nix b/pkgs/by-name/go/gothub/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  version = "0-unstable-2026-04-06";
> +  rev = "0bc0ec59222bfb09fb29fec4136133e220072285";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromCodeberg {
> +    inherit (finalAttrs) rev;
> +
> +    owner = finalAttrs.pname;

All `finalAttrs.pname` should be changed to their hardcoded value (`"gothub"`)
- https://github.com/NixOS/nixpkgs/issues/277994
