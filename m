From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-static-digest: init at 0.4.1
Date: Sun, 19 Jul 2026 20:07:12 +0000
Message-ID: <533446.rc3611270382@nixpkgs.nixlore.dev>
In-Reply-To: <533446.patch.60b3b829befc@nixpkgs.nixlore.dev>
References: <533446@nixpkgs.nixlore.dev> <533446.patch.60b3b829befc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533446#discussion_r3611270382
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-static-digest/default.nix b/pkgs/development/python-modules/flask-static-digest/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = "flask-static-digest";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-A+NELUCjYTkUYbL0TIPvgGcJ49YRgoBn/eJRxi/yLyc=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    wheel

wheel is not required most of the time. Did you try building without it?
