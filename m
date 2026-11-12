From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtsam: init at 4.3.0
Date: Thu, 12 Nov 2026 16:59:43 +0000
Message-ID: <550188.rc4553607850@nixpkgs.nixlore.dev>
In-Reply-To: <550188.patch.97d0ca9d5dad@nixpkgs.nixlore.dev>
References: <550188@nixpkgs.nixlore.dev> <550188.patch.97d0ca9d5dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550188#discussion_r4553607850
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtsam/package.nix b/pkgs/by-name/gt/gtsam/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +  propagatedBuildInputs = [
> +    boost
> +    eigen
> +  ]
> +  ++ lib.optionals withTbb [ onetbb ];
> +
> +  cmakeFlags = [
> +    # TODO: enable GTSAM_USE_SYSTEM_SPECTRA after https://github.com/borglab/gtsam/pull/2632 lands

The PR has landed in 4.3.0.
