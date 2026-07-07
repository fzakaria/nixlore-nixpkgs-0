From: "skyethepinkcat" <skyethepinkcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvox: init at 8.26.2
Date: Tue, 07 Jul 2026 20:22:38 +0000
Message-ID: <496295.rc3539417275@nixpkgs.nixlore.dev>
In-Reply-To: <496295.rc3537063200@nixpkgs.nixlore.dev>
References: <496295@nixpkgs.nixlore.dev> <496295.rc3537063200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496295#discussion_r3539417275
X-GitHub-Login: skyethepinkcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvox/package.nix b/pkgs/by-name/op/openvox/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  bundlerUpdateScript,
> +  lib,
> +  openvox,
> +  ruby_3_4,
> +  testers,
> +}:
> +
> +(bundlerApp.override { ruby = ruby_3_4; }) {

Personally prefer with parentheses.
