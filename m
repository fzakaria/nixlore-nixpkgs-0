From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.threadpool: drop
Date: Tue, 23 Dec 2025 10:33:27 +0000
Message-ID: <473484.rc2642726383@nixpkgs.nixlore.dev>
In-Reply-To: <473484.patch.45bf3ec4c647@nixpkgs.nixlore.dev>
References: <473484@nixpkgs.nixlore.dev> <473484.patch.45bf3ec4c647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473484#discussion_r2642726383
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -480,6 +478,7 @@ mapAliases {
>    Theano = throw "'Theano' has been renamed to/replaced by 'theano'"; # Converted to throw 2025-10-29
>    TheanoWithCuda = throw "'TheanoWithCuda' has been renamed to/replaced by 'theanoWithCuda'"; # Converted to throw 2025-10-29
>    TheanoWithoutCuda = throw "'TheanoWithoutCuda' has been renamed to/replaced by 'theanoWithoutCuda'"; # Converted to throw 2025-10-29
> +  threadpool = throw "'threadpool' has been removed, since its source is unavailable"; # Added 2025-12-22

https://pypi.org/project/threadpool/#description

The source is still there, but it's obsolete
