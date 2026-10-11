From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttt: init at 1.8.0
Date: Sun, 11 Oct 2026 01:08:52 +0000
Message-ID: <566783.rc4239813253@nixpkgs.nixlore.dev>
In-Reply-To: <566783.rc4205284991@nixpkgs.nixlore.dev>
References: <566783@nixpkgs.nixlore.dev> <566783.rc4205284991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566783#discussion_r4239813253
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tt/ttt/package.nix b/pkgs/by-name/tt/ttt/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  ];
> +
> +  subPackages = [ "cmd/ttt" ];
> +
> +  nativeBuildInputs = [ makeBinaryWrapper ];
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/${finalAttrs.meta.mainProgram} \

This is also widely used. https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+finalAttrs.meta.mainProgram&type=code&p=2
