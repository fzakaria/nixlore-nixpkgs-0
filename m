From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lctime: init at 0.0.26
Date: Tue, 14 Oct 2025 09:20:47 +0000
Message-ID: <437210.rc2428486066@nixpkgs.nixlore.dev>
In-Reply-To: <437210.patch.230ef104b552@nixpkgs.nixlore.dev>
References: <437210@nixpkgs.nixlore.dev> <437210.patch.230ef104b552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437210#discussion_r2428486066
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lc/lctime/package.nix b/pkgs/by-name/lc/lctime/package.nix
> @@ -0,0 +1,105 @@
> +{
> +  lib,

I suggest to apply some sort of ordering of function parameters (logical/alphabetical)
