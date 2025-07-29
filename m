From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnunet-messenger-cli: init at 0.3.1
Date: Tue, 29 Jul 2025 18:15:04 +0000
Message-ID: <429400.rc2240608724@nixpkgs.nixlore.dev>
In-Reply-To: <429400.rc2240594232@nixpkgs.nixlore.dev>
References: <429400@nixpkgs.nixlore.dev> <429400.rc2240594232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429400#discussion_r2240608724
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnunet-messenger-cli/package.nix b/pkgs/by-name/gn/gnunet-messenger-cli/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pname = "gnunet-messenger-cli";
> +  version = "0.3.1";
> +
> +  src = fetchgit {
> +    url = "https://git.gnunet.org/messenger-cli.git";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-8Iby3IZXEZJ1dqVV62xDzXx/qq7JKhVtn6ZLb697ZSw=";
> +  };

Yes?.. fetchgit is a perfectly good solution
