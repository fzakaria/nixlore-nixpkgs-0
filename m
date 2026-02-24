From: "p0lyw0lf" <p0lyw0lf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tracerite: enable tests, fix license
Date: Tue, 24 Feb 2026 21:49:54 +0000
Message-ID: <493785.rc2849722801@nixpkgs.nixlore.dev>
In-Reply-To: <493785.patch.6e178d4b2a76@nixpkgs.nixlore.dev>
References: <493785@nixpkgs.nixlore.dev> <493785.patch.6e178d4b2a76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493785#discussion_r2849722801
X-GitHub-Login: p0lyw0lf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tracerite/default.nix b/pkgs/development/python-modules/tracerite/default.nix
> @@ -29,20 +31,24 @@ buildPythonPackage rec {
>      html5tagger
>    ];
>  
> -  postInstall = ''
> -    cp tracerite/style.css $out/${python.sitePackages}/tracerite

I can confirm this is safe to remove
