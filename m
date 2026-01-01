From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morse_cli: init at 1.16.4
Date: Thu, 01 Jan 2026 20:19:32 +0000
Message-ID: <475017.rc2656588693@nixpkgs.nixlore.dev>
In-Reply-To: <475017.patch.715e1b2e1aa8@nixpkgs.nixlore.dev>
References: <475017@nixpkgs.nixlore.dev> <475017.patch.715e1b2e1aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475017#discussion_r2656588693
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/morse_cli/package.nix b/pkgs/by-name/mo/morse_cli/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    repo = "morse_cli";
> +    tag = version;
> +    hash = "sha256-EhrKMMbWJ6gweAt2EudyO7vHZ9ITjRYagE4k+QuUnOo=";
> +  };
> +
> +  buildInputs = [
> +    pkg-config
> +    pkgconf

Both? Likely only need one of them (also they should be in nativeBuildInputs)
