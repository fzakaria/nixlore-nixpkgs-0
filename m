From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuple: init at 3.2.0
Date: Sat, 25 Apr 2026 13:38:08 +0000
Message-ID: <495506.rc3142005708@nixpkgs.nixlore.dev>
In-Reply-To: <495506.rc3114477573@nixpkgs.nixlore.dev>
References: <495506@nixpkgs.nixlore.dev> <495506.rc3114477573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495506#discussion_r3142005708
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tuple/linux.nix b/pkgs/by-name/tu/tuple/linux.nix
> @@ -0,0 +1,44 @@
> [...]
> +  dontUnpack = true;
> +  dontBuild = true;
> +  dontPatchELF = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 $src $out/libexec/tuple

Sorry, I do not understand what you mean and what should change, could you clarify, please?

In case it was not clear, it is unfree and the source code is not available, not sure there is a use for these specific phases
