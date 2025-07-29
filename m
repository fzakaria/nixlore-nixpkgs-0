From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnunet-messenger-cli: init at 0.3.1
Date: Tue, 29 Jul 2025 18:10:37 +0000
Message-ID: <429400.rc2240599661@nixpkgs.nixlore.dev>
In-Reply-To: <429400.patch.e10444995e16@nixpkgs.nixlore.dev>
References: <429400@nixpkgs.nixlore.dev> <429400.patch.e10444995e16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429400#discussion_r2240599661
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libgnunetchat/package.nix b/pkgs/by-name/li/libgnunetchat/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  name = "libgnunetchat";
> +  version = "0.5.3";
> +
> +  src = fetchgit {
> +    url = "https://git.gnunet.org/libgnunetchat.git";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-DhXPYa8ya9cEbwa4btQTrpjfoTGhzBInWXXH4gmDAQw=";
> +  };

same here, why not tarballs? (god bless CGit)
