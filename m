From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Fri, 13 Nov 2026 17:07:08 +0000
Message-ID: <569784.rc4566296432@nixpkgs.nixlore.dev>
In-Reply-To: <569784.rc4565991522@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev> <569784.rc4565991522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#discussion_r4566296432
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/headroom/package.nix b/pkgs/by-name/he/headroom/package.nix
> @@ -0,0 +1,335 @@
> [...]
> +    "test_run_server_removes_the_socket_on_exit"
> +  ];
> +
> +  nativeCheckInputs =
> +    with pythonPackages;
> +    [
> +      cryptography
> +      git

I spent like four minutes trying to figure out how to apply suggestions in the new GitHub UI, but no luck… I'll just do it the old fashioned way.
