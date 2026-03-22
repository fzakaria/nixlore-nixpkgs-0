From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vibe-audio-visualizer: init at 3.0.0
Date: Sun, 22 Mar 2026 18:03:26 +0000
Message-ID: <495129.rc2971854265@nixpkgs.nixlore.dev>
In-Reply-To: <495129.rc2971808066@nixpkgs.nixlore.dev>
References: <495129@nixpkgs.nixlore.dev> <495129.rc2971808066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495129#discussion_r2971854265
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vibe-audio-visualizer/package.nix b/pkgs/by-name/vi/vibe-audio-visualizer/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  ];
> +
> +  # tests require a gpu (which requires `hardware.graphics.enable = true`)
> +  doCheck = false;
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/vibe \
> +      --suffix LD_LIBRARY_PATH : ${

Can you please explain how I should use `pacthelf` here?
Should I use `--set-rpath`/`--shrink-path`?
