From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aerion: init at 0.3.2
Date: Tue, 19 May 2026 08:37:35 +0000
Message-ID: <521267.rc3264835912@nixpkgs.nixlore.dev>
In-Reply-To: <521267.patch.6f542178213c@nixpkgs.nixlore.dev>
References: <521267@nixpkgs.nixlore.dev> <521267.patch.6f542178213c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521267#discussion_r3264835912
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aerion/package.nix b/pkgs/by-name/ae/aerion/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +  gtk3,
> +  webkitgtk_4_1,
> +  glib,
> +}:
> +
> +let
> +  version = "0.2.3";
> +  commitRev = "95a57a27bf58be762e82ca25f66048d1d4504034";

Why not use the tag?
