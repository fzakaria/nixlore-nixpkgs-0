From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnunet-messenger-cli: init at 0.3.1
Date: Wed, 30 Jul 2025 03:27:06 +0000
Message-ID: <429400.rc2241447709@nixpkgs.nixlore.dev>
In-Reply-To: <429400.rc2240599661@nixpkgs.nixlore.dev>
References: <429400@nixpkgs.nixlore.dev> <429400.rc2240599661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429400#discussion_r2241447709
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

Okay then 😌
