From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nh: 4.4.2 -> 4.5.0
Date: Fri, 13 Nov 2026 13:50:23 +0000
Message-ID: <578415.rc4564089612@nixpkgs.nixlore.dev>
In-Reply-To: <578415.patch.b375382a1fa1@nixpkgs.nixlore.dev>
References: <578415@nixpkgs.nixlore.dev> <578415.patch.b375382a1fa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578415#discussion_r4564089612
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
> @@ -1,46 +1,140 @@
> [...]
> +    owner = "nix-community";
> +    repo = "nh";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-MZk0y+/pHzZahqL162aLfTaHaeNVa4rONRyRFnPPsGs=";
> +  };
> +
> +  __structuredAttrs = true;
> +  strictDeps = true;

I believe this is the default in `buildRustPackage`. Not a blocker of course, but might be redundant.
