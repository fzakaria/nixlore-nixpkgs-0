From: "wariuccio" <wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.miniflux: init at 1.1.4
Date: Fri, 12 Dec 2025 17:31:08 +0000
Message-ID: <470195.rc2615044648@nixpkgs.nixlore.dev>
In-Reply-To: <470195.rc2614967924@nixpkgs.nixlore.dev>
References: <470195@nixpkgs.nixlore.dev> <470195.rc2614967924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470195#discussion_r2615044648
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/miniflux/default.nix b/pkgs/development/python-modules/miniflux/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  dependencies = [ requests ];
> +  meta = {
> +    description = "Miniflux Python API Client";
> +    homepage = "https://github.com/miniflux/python-client";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ wariuccio ];
> +  };
> +}

Thanks for the feedback. How can I run tests locally?

Looking at the [README of the project](https://github.com/miniflux/python-client?tab=readme-ov-file#running-tests) I see they say to run the tests with `python3 -m unittest -v` so it appears they are using `unittest`, not `pytests`. Do we need to do something different to enable them?
