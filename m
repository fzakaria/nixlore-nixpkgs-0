From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracula-theme: reinstate at 4.0.0-unstable
Date: Sun, 02 Aug 2026 15:19:36 +0000
Message-ID: <548380.rc3699492975@nixpkgs.nixlore.dev>
In-Reply-To: <548380.patch.7d5335b38ff8@nixpkgs.nixlore.dev>
References: <548380@nixpkgs.nixlore.dev> <548380.patch.7d5335b38ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548380#discussion_r3699492975
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dracula-theme/package.nix b/pkgs/by-name/dr/dracula-theme/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  unstableGitUpdater,
> +}:
> +
> +let
> +  themeName = "Dracula";
> +  version = "4.0.0-unstable-2026-03-01";

Can be inlined into the single usage
