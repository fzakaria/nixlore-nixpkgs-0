From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sg-323: init at 1.0.1
Date: Thu, 18 Dec 2025 03:15:24 +0000
Message-ID: <470466.rc2629374926@nixpkgs.nixlore.dev>
In-Reply-To: <470466.patch.b801cc57b60e@nixpkgs.nixlore.dev>
References: <470466@nixpkgs.nixlore.dev> <470466.patch.b801cc57b60e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470466#discussion_r2629374926
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +    alsa-lib
> +    expat
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    pushd SG323_artefacts/Release

I don't see a reason to use `pushd/popd` instead of regular `cd`.

###### Not required for approval.  Accept or dismiss at your own discretion. (See also https://github.com/NixOS/nixpkgs/issues/387072)
