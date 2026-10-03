From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lasuite-messages: init at 0.10.0; nixos/lasuite-messages: init
Date: Sat, 03 Oct 2026 15:40:14 +0000
Message-ID: <569727.rc4173767798@nixpkgs.nixlore.dev>
In-Reply-To: <569727.patch.a8caac948659@nixpkgs.nixlore.dev>
References: <569727@nixpkgs.nixlore.dev> <569727.patch.a8caac948659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569727#discussion_r4173767798
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libpff-python/default.nix b/pkgs/development/python-modules/libpff-python/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    unittestCheckHook
> +  ];
> +
> +  unittestFlagsArray = [
> +    "-s"
> +    "tests"
> +    "-p"
> +    "'pypff*.py'"

I'm doubtful this can work because the `*` is literal inside the single quote? Are you sure unit tests are matched?
