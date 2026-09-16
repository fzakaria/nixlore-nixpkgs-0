From: "maxmosk" <maxmosk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildstream-plugins-community: init at 2.3.3
Date: Wed, 16 Sep 2026 09:22:49 +0000
Message-ID: <563555.rc4024443582@nixpkgs.nixlore.dev>
In-Reply-To: <563555.rc4021889102@nixpkgs.nixlore.dev>
References: <563555@nixpkgs.nixlore.dev> <563555.rc4021889102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563555#discussion_r4024443582
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildstream-plugins-community/default.nix b/pkgs/development/python-modules/buildstream-plugins-community/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  meta = {
> +    description = "BuildStream community plugins";
> +    homepage = "https://gitlab.com/BuildStream/buildstream-plugins-community";
> +    platforms = lib.platforms.linux;
> +    license = lib.licenses.lgpl21;
> +    maintainers = with lib.maintainers; [ maxmosk ];
> +  };
> +}

Applied, thanks!
