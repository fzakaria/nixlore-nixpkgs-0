From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alice-tools: move to by-name, modernize
Date: Mon, 29 Dec 2025 14:30:35 +0000
Message-ID: <474910.rc2651099513@nixpkgs.nixlore.dev>
In-Reply-To: <474910.r3616015308@nixpkgs.nixlore.dev>
References: <474910@nixpkgs.nixlore.dev> <474910.r3616015308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474910#discussion_r2651099513
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alice-tools-gui/package.nix b/pkgs/by-name/al/alice-tools-gui/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  stdenv,
> +  qt6,
> +  qt5,
> +  testers,
> +  alice-tools,
> +}:
> +let
> +  qt = if stdenv.hostPlatform.isDarwin then qt5 else qt6;

Why remove the option to let users pick the Qt major version?
