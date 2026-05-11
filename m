From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comigo: init at 1.2.30
Date: Mon, 11 May 2026 06:58:13 +0000
Message-ID: <518908.rc3216864403@nixpkgs.nixlore.dev>
In-Reply-To: <518908.rc3216744959@nixpkgs.nixlore.dev>
References: <518908@nixpkgs.nixlore.dev> <518908.rc3216744959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518908#discussion_r3216864403
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comigo/package.nix b/pkgs/by-name/co/comigo/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ldflags = [
> +    "-s"
> +    "-w"
> +  ];
> +
> +  __structuredAttrs = true;
> +
> +  meta = {

It already has `meta.platforms` (see: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/go/module.nix#L408). This is a simple CLI tool with no dependencies, so it's basically the same as `go.meta.platforms`.
