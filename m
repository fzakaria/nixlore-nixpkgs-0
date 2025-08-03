From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] systemd: remove bash
Date: Sun, 03 Aug 2025 17:13:12 +0000
Message-ID: <429972.rc2250055908@nixpkgs.nixlore.dev>
In-Reply-To: <429972.rc2247684987@nixpkgs.nixlore.dev>
References: <429972@nixpkgs.nixlore.dev> <429972.rc2247684987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429972#discussion_r2250055908
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audit/package.nix b/pkgs/by-name/au/audit/package.nix
> @@ -81,6 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
>      # capability dropping, currently mostly for plugins as those get spawned as root
>      # see auditd-plugins(5)
>      "--with-libcap-ng=yes"
> +    "--libexecdir=${placeholder "bin"}/libexec"

See this comment: https://github.com/NixOS/nixpkgs/pull/429438#discussion_r2249157504

Rebasing when https://github.com/NixOS/nixpkgs/pull/429438 is merged.
