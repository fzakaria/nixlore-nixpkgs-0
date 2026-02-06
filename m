From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixhist: init at 1.0.0
Date: Fri, 06 Feb 2026 14:00:03 +0000
Message-ID: <485259.rc2774300881@nixpkgs.nixlore.dev>
In-Reply-To: <485259.patch.cbaf40d41211@nixpkgs.nixlore.dev>
References: <485259@nixpkgs.nixlore.dev> <485259.patch.cbaf40d41211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485259#discussion_r2774300881
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixhist/package.nix b/pkgs/by-name/ni/nixhist/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    owner = "daskladas";
> +    repo = "nixhist";
> +    rev = "v${version}";
> +    hash = "sha256-Y7GisoFi96I9JeuNw4aKZpfcEZp13A8NfS5vzfsR9Mk=";
> +  };
> +
> +  cargoHash = "sha256-/7JHIU0REuEaPWPSAM5QsW0d6dZz+cCfhlX1ytUH5Lc=";
> +  doCheck = false;

Why?
