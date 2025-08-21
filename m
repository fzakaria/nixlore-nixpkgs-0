From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] various: move to by-name
Date: Thu, 21 Aug 2025 15:47:53 +0000
Message-ID: <435514.rc2291470485@nixpkgs.nixlore.dev>
In-Reply-To: <435514.patch.1535d4e5048a@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev> <435514.patch.1535d4e5048a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514#discussion_r2291470485
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15847,10 +15847,6 @@ with pkgs;
>      }
>    );
>  
> -  wraith = callPackage ../applications/networking/irc/wraith {
> -    openssl = openssl_1_1;

I suspect that @emilazy would have dropped this package as a result. 

Note that the new location is https://github.com/wraith/wraith and as of https://github.com/wraith/wraith/commit/cb07eea210794a3767942f62ba889691b7d28e47 OpenSSL 3 works.
