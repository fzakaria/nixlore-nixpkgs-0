From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mihomo-tui: init at 0.6.0
Date: Mon, 19 Oct 2026 22:46:28 +0000
Message-ID: <547113.rc4319636707@nixpkgs.nixlore.dev>
In-Reply-To: <547113.patch.c7c44ee0eb8b@nixpkgs.nixlore.dev>
References: <547113@nixpkgs.nixlore.dev> <547113.patch.c7c44ee0eb8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547113#discussion_r4319636707
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mihomo-tui/package.nix b/pkgs/by-name/mi/mihomo-tui/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    # the build.rustflags in the upstream .cargo/config.toml.
> +    RUSTFLAGS = "--cfg tokio_unstable";
> +
> +    # build.rs requires Git describe metadata to generate the --version information.
> +    VERGEN_GIT_DESCRIBE = "v${finalAttrs.version}";
> +    VERGEN_BUILD_DATE = "2026-10-08";
> +    VERGEN_DEFAULT_ON_ERROR = "1";
> +  };

```suggestion
  };

  __darwinAllowLocalNetworking = true;
```

this probably fixes the build failure
