From: "CodeF53" <CodeF53@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprwhspr-rs: init at 0.3.20
Date: Wed, 04 Feb 2026 05:35:28 +0000
Message-ID: <486473.rc2762292310@nixpkgs.nixlore.dev>
In-Reply-To: <486473.patch.5775f3d6d3ab@nixpkgs.nixlore.dev>
References: <486473@nixpkgs.nixlore.dev> <486473.patch.5775f3d6d3ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486473#discussion_r2762292310
X-GitHub-Login: CodeF53
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprwhspr-rs/package.nix b/pkgs/by-name/hy/hyprwhspr-rs/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    alsa-lib
> +    onnxruntime
> +    systemd
> +    libxkbcommon
> +  ];
> +
> +  # fix hardcoded binary/assets paths
> +  postPatch = ''

I'm in talks with @cau1k regarding edits to make these patches unnecessary
