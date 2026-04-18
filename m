From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pdf-oxide: init at 0.3.32
Date: Sat, 18 Apr 2026 17:58:15 +0000
Message-ID: <510999.rc3105590030@nixpkgs.nixlore.dev>
In-Reply-To: <510999.rc3105010788@nixpkgs.nixlore.dev>
References: <510999@nixpkgs.nixlore.dev> <510999.rc3105010788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510999#discussion_r3105590030
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdf-oxide/default.nix b/pkgs/development/python-modules/pdf-oxide/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  rustPlatform,
> +
> +  # optional-dependencies
> +  onnxruntime,
> +
> +  # tests
> +  pytestCheckHook,
> +  ...

Thanks I have updated it
