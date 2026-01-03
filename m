From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-pass-cli: init at 1.3.2
Date: Sat, 03 Jan 2026 10:25:44 +0000
Message-ID: <470407.rc2658849045@nixpkgs.nixlore.dev>
In-Reply-To: <470407.rc2658650854@nixpkgs.nixlore.dev>
References: <470407@nixpkgs.nixlore.dev> <470407.rc2658650854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470407#discussion_r2658849045
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-pass-cli/package.nix b/pkgs/by-name/pr/proton-pass-cli/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  dontUnpack = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 $src $out/bin/pass-cli

I'm not sure what you mean here. Since, I don't unpack the source it isn't in the CWD.
