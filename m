From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kaidan: 0.13.0-unstable-2025-12-25 -> 0.14.0
Date: Sun, 11 Jan 2026 07:48:49 +0000
Message-ID: <478807.rc2679318011@nixpkgs.nixlore.dev>
In-Reply-To: <478807.patch.c3a7ba5e656f@nixpkgs.nixlore.dev>
References: <478807@nixpkgs.nixlore.dev> <478807.patch.c3a7ba5e656f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478807#discussion_r2679318011
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kaidan/package.nix b/pkgs/by-name/ka/kaidan/package.nix
> @@ -21,14 +21,14 @@
> [...]
>  
>    src = fetchFromGitLab {
>      domain = "invent.kde.org";
>      owner = "network";
>      repo = "kaidan";
> -    rev = "834d89c2115a48188e827089db05a88db5dc1f8f";
> -    hash = "sha256-o7x6Ib9zL4akzjvz+mSACQHyj2xH6RzoCniumNjK1lw=";
> +    tag = "v${finalAttrs.version}";

The update script currently targets unstable, so we should either update this to unstable or change the script, else it will break.
