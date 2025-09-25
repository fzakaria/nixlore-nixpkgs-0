From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vial: build from source
Date: Thu, 25 Sep 2025 12:29:47 +0000
Message-ID: <445989.rc2378924150@nixpkgs.nixlore.dev>
In-Reply-To: <445989.rc2378813161@nixpkgs.nixlore.dev>
References: <445989@nixpkgs.nixlore.dev> <445989.rc2378813161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445989#discussion_r2378924150
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fbs/default.nix b/pkgs/development/python-modules/fbs/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  meta = {
> +    description = "Framework for creating cross-platform desktop applications with Python and Qt";
> +    homepage = "https://build-system.fman.io";
> +    license = lib.licenses.gpl3Plus;
> +    platforms = python.meta.platforms;
> +    changelog = "https://github.com/mherrmann/fbs/releases/tag/${src.tag}";
> +    maintainers = [ ];

I don't really use `vial` anymore, and I was planning on dropping myself from maintainers of a lot of packages.
