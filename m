From: "LeFaucheur0769" <LeFaucheur0769@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustfetch: init at 0.2.0
Date: Wed, 18 Feb 2026 20:47:29 +0000
Message-ID: <491498.rc2824380906@nixpkgs.nixlore.dev>
In-Reply-To: <491498.rc2824228885@nixpkgs.nixlore.dev>
References: <491498@nixpkgs.nixlore.dev> <491498.rc2824228885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491498#discussion_r2824380906
X-GitHub-Login: LeFaucheur0769
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rustfetch/package.nix b/pkgs/by-name/ru/rustfetch/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "lemuray";
> +    repo = "rustfetch";
> +    tag = "v$finalAttrs.version}";
> +    hash = "sha256-gyWnahj1A+iXUQlQ1O1H1u7K5euYQOld9qWm99Vjaeg=";
> +  };
> +  cargoHash = "sha256-9atn5qyBDy4P6iUoHFhg+TV6Ur71fiah4oTJbBMeEy4=";

Strange the first time i built it i thought it was this hash
