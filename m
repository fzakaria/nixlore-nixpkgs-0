From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-qtun-plugin: init at 0.3.0
Date: Fri, 05 Sep 2025 19:37:52 +0000
Message-ID: <440323.rc2325900123@nixpkgs.nixlore.dev>
In-Reply-To: <440323.patch.6816db8a69af@nixpkgs.nixlore.dev>
References: <440323@nixpkgs.nixlore.dev> <440323.patch.6816db8a69af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440323#discussion_r2325900123
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadowsocks-qtun-plugin/package.nix b/pkgs/by-name/sh/shadowsocks-qtun-plugin/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    repo = "qtun";
> +    rev = "v${version}";
> +    hash = "sha256-JYwbDlza/EuWeEiO8KS96y7koIbpOocBKS5VZjyzP6g=";
> +  };
> +
> +  cargoPatches = [
> +    # repo does not contain lock file
> +    ./cargo-lock.diff

just vendor the lock file directly, like in `pkgs/by-name/te/termbg/package.nix`
