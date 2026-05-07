From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: add shell completions
Date: Thu, 07 May 2026 23:57:37 +0000
Message-ID: <509723.rc3205333563@nixpkgs.nixlore.dev>
In-Reply-To: <509723.rc3204955248@nixpkgs.nixlore.dev>
References: <509723@nixpkgs.nixlore.dev> <509723.rc3204955248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509723#discussion_r3205333563
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -171,6 +173,10 @@ let
>        $out/bin/flutter config --android-sdk $HOME
>        $out/bin/flutter --version | fgrep --quiet '${builtins.substring 0 10 engineVersion}'
>  
> +      $out/bin/flutter bash-completion "$TMPDIR/flutter.bash"
> +      installShellCompletion --bash "$TMPDIR/flutter.bash"
> +      installShellCompletion --zsh "$TMPDIR/flutter.bash"

I think that would always be true so I'm not sure why it would need to be guarded.
