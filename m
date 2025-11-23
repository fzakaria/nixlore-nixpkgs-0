From: "rickyelopez" <rickyelopez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dell-bios-fan-control: init package and module
Date: Sun, 23 Nov 2025 20:47:25 +0000
Message-ID: <439978.rc2554312429@nixpkgs.nixlore.dev>
In-Reply-To: <439978.patch.b08382f30da3@nixpkgs.nixlore.dev>
References: <439978@nixpkgs.nixlore.dev> <439978.patch.b08382f30da3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439978#discussion_r2554312429
X-GitHub-Login: rickyelopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dell-bios-fan-control/package.nix b/pkgs/by-name/de/dell-bios-fan-control/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    hash = "sha256-3ihzvwL86c9VJDfGpbWpkOwZ7qU0E5U2UuOeCwPMR1s=";
> +  };
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  hardeningDisable = [
> +    "fortify"
> +  ];

turns out my local testing was bad and the binary that was being built by nix was completely non-functional. Had to disable this protection for the binary to actually function.
