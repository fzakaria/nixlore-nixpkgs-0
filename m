From: "ProxyVT" <ProxyVT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ariang-native: init at 1.3.14
Date: Thu, 24 Sep 2026 13:09:35 +0000
Message-ID: <562354.rc4093959796@nixpkgs.nixlore.dev>
In-Reply-To: <562354.rc4066359764@nixpkgs.nixlore.dev>
References: <562354@nixpkgs.nixlore.dev> <562354.rc4066359764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562354#discussion_r4093959796
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/ariang-native/package.nix b/pkgs/by-name/ar/ariang-native/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +    hash = "sha256-ByQPAZVQEqqjD7th0wq06NdOsAR7YchWpV3LHu4QzTk=";
> +  };
> +
> +  dontNpmBuild = true;
> +  npmDepsFetcherVersion = 2;
> +  npmDepsHash = "sha256-mTu/QcsPq7YoUSuKtS34P+y38oIoB3zyuDL9ELQDoBQ=";
> +
> +  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";

I've tested `--ignore-scripts` - doesn't break the build and works without `env`, so added it.
