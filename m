From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth-devel: init at 1.19.16.1
Date: Sat, 18 Oct 2025 10:23:19 +0000
Message-ID: <453173.rc2442038392@nixpkgs.nixlore.dev>
In-Reply-To: <453173.rc2442000852@nixpkgs.nixlore.dev>
References: <453173@nixpkgs.nixlore.dev> <453173.rc2442000852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453173#discussion_r2442038392
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wesnoth-devel/package.nix b/pkgs/by-name/we/wesnoth-devel/package.nix
> @@ -0,0 +1,7 @@
> +{
> +  wesnoth,
> +}:
> +
> +wesnoth.override {

I see, I wasn't sure if that way was deprecated because I noticed packages doing overrides in by-name like that. Thanks!
