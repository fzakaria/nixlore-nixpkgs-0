From: "bjsowa" <bjsowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysconfig: init at 1.28.0.4712
Date: Mon, 27 Jul 2026 17:36:18 +0000
Message-ID: <544280.rc3659535116@nixpkgs.nixlore.dev>
In-Reply-To: <544280.rc3648619621@nixpkgs.nixlore.dev>
References: <544280@nixpkgs.nixlore.dev> <544280.rc3648619621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544280#discussion_r3659535116
X-GitHub-Login: bjsowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/sysconfig/package.nix b/pkgs/by-name/sy/sysconfig/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +  pango,
> +  systemd,
> +  # FHS runtime deps (dlopen'd)
> +  libGL,
> +}:
> +
> +let
> +  package = stdenvNoCC.mkDerivation rec {

changed it
