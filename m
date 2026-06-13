From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] music-assistant: 2.8.7 -> 2.9.4
Date: Sat, 13 Jun 2026 20:46:44 +0000
Message-ID: <523179.rc3408586353@nixpkgs.nixlore.dev>
In-Reply-To: <523179.r4432123946@nixpkgs.nixlore.dev>
References: <523179@nixpkgs.nixlore.dev> <523179.r4432123946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523179#discussion_r3408586353
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiovban-pyaudio/default.nix b/pkgs/development/python-modules/aiovban-pyaudio/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  sourceRoot = "${aiovban.src.name}/aiovban_pyaudio";
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [
> +    aiovban
> +    pyaudio
> +  ];

missing cli extra and add toplevel attribute

https://github.com/wmbest2/aiovban/blob/main/aiovban_pyaudio/pyproject.toml#L30-L34
