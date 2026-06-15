From: "rattboi" <rattboi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noiz2sa: init at 0.52
Date: Mon, 15 Jun 2026 23:16:02 +0000
Message-ID: <526632.rc3417120848@nixpkgs.nixlore.dev>
In-Reply-To: <526632.rc3401647689@nixpkgs.nixlore.dev>
References: <526632@nixpkgs.nixlore.dev> <526632.rc3401647689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526632#discussion_r3417120848
X-GitHub-Login: rattboi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noiz2sa/package.nix b/pkgs/by-name/no/noiz2sa/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  pname = "noiz2sa";
> +  version = "0.52";
> +
> +  src = fetchurl {
> +    url = "https://abagames.sakura.ne.jp/windows/noiz2sa${
> +      lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version
> +    }.zip";
> +    sha256 = "1z6z72wmz741lx8ql4w6667j3mazhav1i8a6i5qwrcw018a5k5wm";

Everything uses `hash` now.
