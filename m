From: "mahyarmirrashed" <mahyarmirrashed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerfmt: init at 0.3.7
Date: Sat, 26 Jul 2025 05:23:07 +0000
Message-ID: <428515.rc2232582776@nixpkgs.nixlore.dev>
In-Reply-To: <428515.rc2232581874@nixpkgs.nixlore.dev>
References: <428515@nixpkgs.nixlore.dev> <428515.rc2232581874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428515#discussion_r2232582776
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dockerfmt/package.nix b/pkgs/by-name/do/dockerfmt/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-cNxPe0LOZyUxyw43fmTQeoxvXcT9K+not/3SvChBSx4=";
> +  };
> +
> +  vendorHash = "sha256-fLGgvAxSAiVSrsnF7r7EpPKCOOD9jzUsXxVQNWjYq80=";
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgramArg = "version";

What's the reason for it? All that I see is the `no Makefile or custom installCheckPhase, doing nothing` error. So, I assumed that it's benign.
