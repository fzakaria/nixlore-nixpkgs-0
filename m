From: "XBagon" <XBagon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] huenicorn: init at 1.0.11
Date: Sat, 09 Aug 2025 00:08:35 +0000
Message-ID: <432136.rc2264147211@nixpkgs.nixlore.dev>
In-Reply-To: <432136.patch.934f49dc19be@nixpkgs.nixlore.dev>
References: <432136@nixpkgs.nixlore.dev> <432136.patch.934f49dc19be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432136#discussion_r2264147211
X-GitHub-Login: XBagon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/huenicorn/package.nix b/pkgs/by-name/hu/huenicorn/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    pipewire
> +
> +    # builds without these, but cmake complains
> +    libsysprof-capture
> +    pcre2
> +    util-linux
> +    libselinux
> +    libsepol

Unsure about this part, should I just leave them in to be sure?
