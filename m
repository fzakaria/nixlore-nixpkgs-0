From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gologin: init at 4.0.2
Date: Sun, 04 Jan 2026 22:27:28 +0000
Message-ID: <476954.rc2659972156@nixpkgs.nixlore.dev>
In-Reply-To: <476954.patch.6b29aa2bf07a@nixpkgs.nixlore.dev>
References: <476954@nixpkgs.nixlore.dev> <476954.patch.6b29aa2bf07a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476954#discussion_r2659972156
X-GitHub-Login: Hythera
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

I don't think this is going to work as the download link isn't version fixed. The hash would break when they update it.
