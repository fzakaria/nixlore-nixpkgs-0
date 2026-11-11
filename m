From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] veusz: fix runtime
Date: Wed, 11 Nov 2026 19:59:49 +0000
Message-ID: <586342.rc4542662512@nixpkgs.nixlore.dev>
In-Reply-To: <586342.rc4542380114@nixpkgs.nixlore.dev>
References: <586342@nixpkgs.nixlore.dev> <586342.rc4542380114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586342#discussion_r4542662512
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyemf3/default.nix b/pkgs/development/python-modules/pyemf3/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  pythonImportsCheck = [ "pyemf3" ];
> +
> +  meta = with lib; {
> +    description = "Pure Python Enhanced Metafile Library";
> +    homepage = "https://github.com/jeremysanders/pyemf3/";
> +    license = licenses.lgpl21Only;
> +    platforms = platforms.linux;

It's pure python, so it should work on any platforms? correct me if im wrong.
