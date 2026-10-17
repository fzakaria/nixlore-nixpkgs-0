From: "Kihara777" <Kihara777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-bilibili-stream: init at 2.1.5
Date: Sat, 17 Oct 2026 12:34:03 +0000
Message-ID: <574725.rc4302670855@nixpkgs.nixlore.dev>
In-Reply-To: <574725.rc4302616305@nixpkgs.nixlore.dev>
References: <574725@nixpkgs.nixlore.dev> <574725.rc4302616305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574725#discussion_r4302670855
X-GitHub-Login: Kihara777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix b/pkgs/applications/video/obs-studio/plugins/obs-bilibili-stream.nix
> @@ -0,0 +1,69 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Zarosmm";
> +    repo = "obs-bilibili-stream";
> +    tag = finalAttrs.version;
> +    hash = "sha256-cFIPbOHhafsH1YLV8wqnRZF+df3K/cEWP6h6KuZsqNc=";
> +  };
> +
> +  strictDeps = true;

Thanks for the valuable suggestions, investigating...
