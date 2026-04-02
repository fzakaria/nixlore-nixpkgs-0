From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Thu, 02 Apr 2026 11:52:27 +0000
Message-ID: <497465.rc3027591931@nixpkgs.nixlore.dev>
In-Reply-To: <497465.rc3026029443@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.rc3026029443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3027591931
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,249 @@
> [...]
> +
> +      installPhase = ''
> +        runHook preInstall
> +
> +        mkdir -p $out
> +        find . -type d -name node_modules -exec cp -R --parents {} $out \;
> +
> +        runHook postInstall

Normalized the remaining shell commands in this file to GNU-style long options as well, including the remaining `cp`, `chmod`, `mkdir`, and `install` invocations in the touched phases.
