From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icalendar-anonymizer: init at 0.1.4
Date: Thu, 19 Nov 2026 10:35:20 +0000
Message-ID: <590282.rc4627451942@nixpkgs.nixlore.dev>
In-Reply-To: <590282.patch.c93a96bc49a0@nixpkgs.nixlore.dev>
References: <590282@nixpkgs.nixlore.dev> <590282.patch.c93a96bc49a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590282#discussion_r4627451942
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icalendar-anonymizer/package.nix b/pkgs/by-name/ic/icalendar-anonymizer/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +    test = [
> +      click
> +      coverage
> +      hypothesis
> +      pytest-asyncio
> +      pytest-cov
> +      pytest-httpx
> +    ];

Advice from https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4551710743
