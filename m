From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] indilib: 2.2.0 -> 2.2.4.2; indi-3rdparty: 2.2.0 -> 2.2.4
Date: Tue, 04 Aug 2026 00:28:20 +0000
Message-ID: <548533.rc3708598452@nixpkgs.nixlore.dev>
In-Reply-To: <548533.rc3708313549@nixpkgs.nixlore.dev>
References: <548533@nixpkgs.nixlore.dev> <548533.rc3708313549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548533#discussion_r3708598452
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
> @@ -23,35 +27,40 @@
> [...]
> +
>    nativeBuildInputs = [
>      cmake
> +    pkg-config
>    ];
>  
>    nativeInstallCheckInputs = [
> -    versionCheckHook

Yeah, I originally added it, but upstream does not update the version to match their version when doing the x.y.z.1 releases so for them it is then broken. I did not really see an option to modify the version before passing it to the version check hook, otherwise I would have gone that route.
