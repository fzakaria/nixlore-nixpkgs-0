From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beancount-periodic: init at 0.2.1
Date: Thu, 21 Aug 2025 08:03:31 +0000
Message-ID: <435313.rc2290233364@nixpkgs.nixlore.dev>
In-Reply-To: <435313.rc2289407392@nixpkgs.nixlore.dev>
References: <435313@nixpkgs.nixlore.dev> <435313.rc2289407392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435313#discussion_r2290233364
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beancount-periodic/default.nix b/pkgs/development/python-modules/beancount-periodic/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  pythonImportsCheck = [ "beancount_periodic" ];
> +
> +  meta = with lib; {
> +    description = "Beancount plugin to generate periodic transactions";
> +    homepage = "https://github.com/dallaslu/beancount-periodic";
> +    license = with licenses; [ unlicense ];
> +    maintainers = with maintainers; [ polyfloyd ];

Sure
