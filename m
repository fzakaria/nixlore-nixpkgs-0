From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lasuite-messages: init at 0.10.0; nixos/lasuite-messages: init
Date: Sat, 03 Oct 2026 15:41:52 +0000
Message-ID: <569727.rc4173772560@nixpkgs.nixlore.dev>
In-Reply-To: <569727.rc4173767798@nixpkgs.nixlore.dev>
References: <569727@nixpkgs.nixlore.dev> <569727.rc4173767798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569727#discussion_r4173772560
X-GitHub-Login: soyouzpanda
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

Yes, it's not bash which matches the files but it's `unittest discover`. I want to pass `pypff*.py` as an argument to unittest.
