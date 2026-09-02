From: "GiulioCocconi" <GiulioCocconi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinder: init at 0.9.3
Date: Wed, 02 Sep 2026 13:47:24 +0000
Message-ID: <464976.rc3914773896@nixpkgs.nixlore.dev>
In-Reply-To: <464976.rc3914681310@nixpkgs.nixlore.dev>
References: <464976@nixpkgs.nixlore.dev> <464976.rc3914681310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464976#discussion_r3914773896
X-GitHub-Login: GiulioCocconi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cinder/package.nix b/pkgs/by-name/ci/cinder/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +    pkg-config
> +  ]
> +  ++ lib.optionals buildAllSamples [
> +    cairo
> +    patchelf
> +  ];
> +
> +  propagatedBuildInputs = [

Yes
