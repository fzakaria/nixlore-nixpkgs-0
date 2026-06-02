From: "kevinpita" <kevinpita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] herdr: init at 0.7.0
Date: Tue, 02 Jun 2026 22:43:52 +0000
Message-ID: <518310.rc3344891664@nixpkgs.nixlore.dev>
In-Reply-To: <518310.rc3341679777@nixpkgs.nixlore.dev>
References: <518310@nixpkgs.nixlore.dev> <518310.rc3341679777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518310#discussion_r3344891664
X-GitHub-Login: kevinpita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/herdr/package.nix b/pkgs/by-name/he/herdr/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  nativeBuildInputs = [ zig_0_15.hook ];
> +
> +  # Upstream's nix/package.nix sets doCheck = false because the Rust test
> +  # suite is covered by herdr's own CI and several tests are flaky inside
> +  # the Nix sandbox (env-dependent shell behavior, parallel test races on
> +  # temp dirs). Match that intent here.
> +  doCheck = false;

Thanks for the feedback, I have fixed it and bumped to 0.6.6
