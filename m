From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-if-email-exists: init at 0.11.7
Date: Mon, 31 Aug 2026 10:39:23 +0000
Message-ID: <558032.rc3893679778@nixpkgs.nixlore.dev>
In-Reply-To: <558032.rc3891427924@nixpkgs.nixlore.dev>
References: <558032@nixpkgs.nixlore.dev> <558032.rc3891427924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558032#discussion_r3893679778
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/check-if-email-exists/package.nix b/pkgs/by-name/ch/check-if-email-exists/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  env.OPENSSL_NO_VENDOR = 1;
> +
> +  checkFlags = [
> +    "--skip=smtp::tests::should_timeout"
> +    "--skip=tests::test_input_foo_bar_baz"
> +  ];
> +

there are some load-bearing guidelines you might've forgot to read https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
