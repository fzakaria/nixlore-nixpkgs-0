From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.build123d: init at 0.10.0
Date: Mon, 29 Sep 2025 14:48:48 +0000
Message-ID: <433247.rc2388269695@nixpkgs.nixlore.dev>
In-Reply-To: <433247.patch.5a204b9df5b8@nixpkgs.nixlore.dev>
References: <433247@nixpkgs.nixlore.dev> <433247.patch.5a204b9df5b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433247#discussion_r2388269695
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cadquery-ocp/default.nix b/pkgs/development/python-modules/cadquery-ocp/default.nix
> @@ -0,0 +1,233 @@
> [...]
> +      # remove this fetch when bumping OCP and use `fetchSubmodules` above
> +      rev = "7e08fe91a582533c0e668b90cc48ded726639094";
> +      hash = "sha256-Ju2CGJ0fAuh53xA7muaf1mAoqHUI5hc6VJEcjJVxxjU=";
> +      name = "pywrap";
> +    };
> +  };
> +
> +  occt = opencascade-occt.override {

suggest use opencascade-occt' instead of occt
