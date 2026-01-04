From: "Felipe-9" <Felipe-9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gologin: init at 4.0.2
Date: Sun, 04 Jan 2026 22:54:14 +0000
Message-ID: <476954.rc2659986715@nixpkgs.nixlore.dev>
In-Reply-To: <476954.rc2659972156@nixpkgs.nixlore.dev>
References: <476954@nixpkgs.nixlore.dev> <476954.rc2659972156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476954#discussion_r2659986715
X-GitHub-Login: Felipe-9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gologin/package.nix b/pkgs/by-name/go/gologin/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  fetchzip,
> +}:
> +let
> +  pname = "gologin";
> +  version = "4.0.2";
> +
> +  srcTar = fetchzip {
> +    url = "https://dl.gologin.com/gologin.tar";

INDEED this is a issue here, they also dont provide any way to download older versions...
I dont see how to solve this, maybe its better to leave this outside nixpkgs
