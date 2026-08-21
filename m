From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastflix: init at 6.2.1
Date: Fri, 21 Aug 2026 20:21:46 +0000
Message-ID: <501444.rc3833426891@nixpkgs.nixlore.dev>
In-Reply-To: <501444.patch.a5410a3734dc@nixpkgs.nixlore.dev>
References: <501444@nixpkgs.nixlore.dev> <501444.patch.a5410a3734dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501444#discussion_r3833426891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffmpeg-normalize/default.nix b/pkgs/development/python-modules/ffmpeg-normalize/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  pythonRelaxDeps = [ "colorlog" ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    ffmpeg
> +  ];
> +
> +  # Tests require network access and specific ffmpeg features

We could work around the feature but requiring network is not workable for us, unless we want to patch it, which is probably to much work.
