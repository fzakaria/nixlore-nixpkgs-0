From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchItchIo: init
Date: Tue, 27 Jan 2026 18:01:46 +0000
Message-ID: <470088.rc2733215308@nixpkgs.nixlore.dev>
In-Reply-To: <470088.rc2724753433@nixpkgs.nixlore.dev>
References: <470088@nixpkgs.nixlore.dev> <470088.rc2724753433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470088#discussion_r2733215308
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -681,6 +681,8 @@ with pkgs;
>  
>    fetchgx = callPackage ../build-support/fetchgx { };
>  
> +  fetchItchIo = callPackage ../build-support/fetchitchio { };

Nope, this is not a package, so it can't go there.
