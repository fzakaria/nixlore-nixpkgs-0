From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nh: 4.4.2 -> 4.5.0
Date: Fri, 13 Nov 2026 12:37:26 +0000
Message-ID: <578415.rc4563326049@nixpkgs.nixlore.dev>
In-Reply-To: <578415.rc4378561351@nixpkgs.nixlore.dev>
References: <578415@nixpkgs.nixlore.dev> <578415.rc4378561351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578415#discussion_r4563326049
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
> @@ -1,46 +1,134 @@
> [...]
> +  rustPlatform,
> +  installShellFiles,
> +  sqlite,
> +  fetchFromGitHub,
> +  nix-update-script,
> +  buildPackages,
> +  sudo,
> +  versionCheckHook,

I also dont think we should have special case for this inside nh
