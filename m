From: "RealDaroche" <RealDaroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kdePackages: Gear 26.08 -> 26.12
Date: Thu, 10 Dec 2026 23:27:06 +0000
Message-ID: <600359.rc4880818202@nixpkgs.nixlore.dev>
In-Reply-To: <600359.rc4880357530@nixpkgs.nixlore.dev>
References: <600359@nixpkgs.nixlore.dev> <600359.rc4880357530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600359#discussion_r4880818202
X-GitHub-Login: RealDaroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/generated/dependencies.json b/pkgs/kde/generated/dependencies.json
> @@ -4342,6 +4380,26 @@
>        "kholidays",
>        "ki18n"
>      ],
> +    "kwi": [

Shouldn't be an issue, something similar happened for `drawy` where the package was introduced into by-name before the project was promoted to KDE gear.

Now metadata exists the same way despite the package definition being elsewhere.
