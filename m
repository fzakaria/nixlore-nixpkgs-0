From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-authenticator: init at 1.0.0
Date: Fri, 01 Aug 2025 05:13:56 +0000
Message-ID: <429909.rc2246925274@nixpkgs.nixlore.dev>
In-Reply-To: <429909.patch.88ec70018bd1@nixpkgs.nixlore.dev>
References: <429909@nixpkgs.nixlore.dev> <429909.patch.88ec70018bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429909#discussion_r2246925274
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-authenticator/package.nix b/pkgs/by-name/pr/proton-authenticator/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    dpkg
> +    autoPatchelfHook
> +    wrapGAppsHook4
> +  ];
> +
> +  buildInputs = [
> +    webkitgtk_4_1
> +  ];

Not necessary + the original way is more diff-friendly if new deps are gonna be added
