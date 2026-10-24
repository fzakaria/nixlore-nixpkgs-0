From: "abhi-kr-2100" <abhi-kr-2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fx-sh: init at 0.0.16
Date: Sat, 24 Oct 2026 15:41:01 +0000
Message-ID: <554712.rc4367608464@nixpkgs.nixlore.dev>
In-Reply-To: <554712.rc4366012200@nixpkgs.nixlore.dev>
References: <554712@nixpkgs.nixlore.dev> <554712.rc4366012200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554712#discussion_r4367608464
X-GitHub-Login: abhi-kr-2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fx/fx-sh/package.nix b/pkgs/by-name/fx/fx-sh/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-NeDAx55Ws3pZJeug8rYEFQaMI2Kf1Smz07nwhhiL+WM=";
> +  };
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  nativeBuildInputs = [ zig.hook ];

Updated to just use `zig`.
