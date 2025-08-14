From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sointu: init at 0.4.1-unstable-2025-08-13
Date: Thu, 14 Aug 2025 01:33:35 +0000
Message-ID: <433507.rc2275042508@nixpkgs.nixlore.dev>
In-Reply-To: <433507.patch.b976804e14c6@nixpkgs.nixlore.dev>
References: <433507@nixpkgs.nixlore.dev> <433507.patch.b976804e14c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433507#discussion_r2275042508
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sointu/package.nix b/pkgs/by-name/so/sointu/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  subPackages = [
> +    "cmd/sointu-track"
> +    "cmd/sointu-compile"
> +    "cmd/sointu-play"
> +  ];
> +
> +  meta = with lib; {

Please don't use `with lib;`
