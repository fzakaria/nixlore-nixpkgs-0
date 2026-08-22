From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneclient: init at 2.9.0
Date: Sat, 22 Aug 2026 18:51:06 +0000
Message-ID: <545530.rc3836760063@nixpkgs.nixlore.dev>
In-Reply-To: <545530.patch.839f2fc4a2ea@nixpkgs.nixlore.dev>
References: <545530@nixpkgs.nixlore.dev> <545530.patch.839f2fc4a2ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545530#discussion_r3836760063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/oneclient/package.nix b/pkgs/by-name/on/oneclient/package.nix
> @@ -0,0 +1,265 @@
> [...]
> +          wayland
> +        ]
> +        ++ lib.optional textToSpeechSupport flite
> +        ++ additionalLibs
> +      );
> +    in
> +    lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      ${lib.getExe rcodesign} sign \

Please add that to nativeBuildInputs indead
