From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shellbar: init at 1.9.0
Date: Sun, 21 Jun 2026 00:50:50 +0000
Message-ID: <533670.rc3447724938@nixpkgs.nixlore.dev>
In-Reply-To: <533670.patch.9b4956d2f728@nixpkgs.nixlore.dev>
References: <533670@nixpkgs.nixlore.dev> <533670.patch.9b4956d2f728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533670#discussion_r3447724938
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shellbar/package.nix b/pkgs/by-name/sh/shellbar/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    "-DCMAKE_BUILD_TYPE=Release"
> +  ];
> +
> +  meta = with lib; {
> +    description = "A Ghostty-like terminal emulator with a configurable command toolbar";
> +    homepage = "https://github.com/rendergraf/shellbar";
> +    license = licenses.mit;
> +    platforms = platforms.linux;

Are you planning to be the maintainer for this package?  If so, check out [this page](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer) for details on adding yourself as a Nixpkgs maintainer.
