From: "abhi-kr-2100" <abhi-kr-2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fx-sh: init at 0.0.16
Date: Sun, 25 Oct 2026 05:28:08 +0000
Message-ID: <554712.rc4369782104@nixpkgs.nixlore.dev>
In-Reply-To: <554712.rc4367761270@nixpkgs.nixlore.dev>
References: <554712@nixpkgs.nixlore.dev> <554712.rc4367761270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554712#discussion_r4369782104
X-GitHub-Login: abhi-kr-2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fx/fx-sh/package.nix b/pkgs/by-name/fx/fx-sh/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  nativeBuildInputs = [ zig ];
> +
> +  zigBuildFlags = [ "--release=safe" ];

My bad, I should have inferred. Removed `zigBuildFlags`. Tested a build on my local computer and ran `nixpkgs-review` on this PR.
