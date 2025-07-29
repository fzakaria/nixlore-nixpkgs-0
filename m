From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnunet-messenger-cli: init at 0.3.1
Date: Tue, 29 Jul 2025 18:15:20 +0000
Message-ID: <429400.rc2240609239@nixpkgs.nixlore.dev>
In-Reply-To: <429400.rc2240599661@nixpkgs.nixlore.dev>
References: <429400@nixpkgs.nixlore.dev> <429400.rc2240599661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429400#discussion_r2240609239
X-GitHub-Login: ethancedwards8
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

fetchgit is a perfectly good solution unless you know something I don't...
