From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwdsphinx: init at 2.0.3
Date: Thu, 28 Aug 2025 09:52:38 +0000
Message-ID: <437378.rc2306884380@nixpkgs.nixlore.dev>
In-Reply-To: <437378.patch.e986605cacbf@nixpkgs.nixlore.dev>
References: <437378@nixpkgs.nixlore.dev> <437378.patch.e986605cacbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437378#discussion_r2306884380
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pw/pwdsphinx/package.nix b/pkgs/by-name/pw/pwdsphinx/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    securestring
> +    zxcvbn
> +  ];
> +
> +  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
> +
> +  disabledTestPaths = [
> +    # test requires an external config in ~/.config

Can't we use a TMPDIR as home and copy the sample config there?
