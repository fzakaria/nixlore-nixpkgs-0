From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flash-mla: init at 1.0.0-unstable-2026-03-31
Date: Tue, 21 Apr 2026 20:49:59 +0000
Message-ID: <508643.rc3120232175@nixpkgs.nixlore.dev>
In-Reply-To: <508643.rc3067736437@nixpkgs.nixlore.dev>
References: <508643@nixpkgs.nixlore.dev> <508643.rc3067736437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508643#discussion_r3120232175
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flash-mla/default.nix b/pkgs/development/python-modules/flash-mla/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  patches = [
> +    (replaceVars ./inject-git-rev.patch {
> +      git_rev = "+${finalAttrs.src.rev}";
> +    })
> +  ];
> +
> +  postPatch = ''

It didn't seem like this very package was consuming it, but I could be wrong.
