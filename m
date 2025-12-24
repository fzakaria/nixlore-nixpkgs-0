From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beetcamp: move beets dependency to `nativeBuildInputs`
Date: Wed, 24 Dec 2025 10:18:17 +0000
Message-ID: <473678.rc2645352271@nixpkgs.nixlore.dev>
In-Reply-To: <473678.rc2644978032@nixpkgs.nixlore.dev>
References: <473678@nixpkgs.nixlore.dev> <473678.rc2644978032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473678#discussion_r2645352271
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beetcamp/default.nix b/pkgs/development/python-modules/beetcamp/default.nix
> @@ -58,7 +61,16 @@ buildPythonPackage {
>      "test_get_html"
>    ];
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru = {
> +    updateScript = nix-update-script { };

> This is not something added in this pr so it should not block this pr in anyway.

Oh you are right, I haven't noticed :). Let's keep it then. It can be removed in a later PR or something.
