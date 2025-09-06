From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] colmap: 3.9.1 -> 3.12.5-unstable-openimageio, poselib: init at 2.0.5
Date: Sat, 06 Sep 2025 22:29:51 +0000
Message-ID: <438672.rc2328389648@nixpkgs.nixlore.dev>
In-Reply-To: <438672.r3193935167@nixpkgs.nixlore.dev>
References: <438672@nixpkgs.nixlore.dev> <438672.r3193935167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438672#discussion_r2328389648
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycolmap/default.nix b/pkgs/development/python-modules/pycolmap/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    homepage = "https://colmap.github.io/index.html";
> +    license = licenses.bsd3;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [
> +      chpatrick
> +    ];
> +  };
> +}

This and some other files fail the CI "Check that files are formatted" check; `CONTRIBUTING.md` now has a `Formatting` section that shows how to run the new auto-formatter.
