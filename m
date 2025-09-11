From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grott: init at 2.8.3
Date: Thu, 11 Sep 2025 10:33:11 +0000
Message-ID: <441941.rc2340053231@nixpkgs.nixlore.dev>
In-Reply-To: <441941.rc2338728825@nixpkgs.nixlore.dev>
References: <441941@nixpkgs.nixlore.dev> <441941.rc2338728825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441941#discussion_r2340053231
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grott/package.nix b/pkgs/by-name/gr/grott/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  };
> +
> +  build-system = [
> +    python3Packages.setuptools
> +  ];
> +
> +  postPatch = ''
> +    cat > pyproject.toml <<'EOF'

You can put the version in with `substitute`.
