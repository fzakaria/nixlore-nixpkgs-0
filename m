From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-dl-ng: init at 0.33.0
Date: Mon, 08 Sep 2025 19:22:59 +0000
Message-ID: <441046.rc2331161862@nixpkgs.nixlore.dev>
In-Reply-To: <441046.rc2331065104@nixpkgs.nixlore.dev>
References: <441046@nixpkgs.nixlore.dev> <441046.rc2331065104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441046#discussion_r2331161862
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tidal-dl-ng/package.nix b/pkgs/by-name/ti/tidal-dl-ng/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +    pyside6
> +    pyqtdarktheme
> +  ];
> +
> +  nativeCheckInputs = [
> +    python3Packages.pytestCheckHook
> +  ];

Actually this won't work because it doesn't fetch from the PATH, only what's defined in the config, so I patched the FFmpeg paths
