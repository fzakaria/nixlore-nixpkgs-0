From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] progress-tracker: fix build due to missing include
Date: Sat, 14 Nov 2026 13:10:57 +0000
Message-ID: <588157.rc4573615181@nixpkgs.nixlore.dev>
In-Reply-To: <588157.patch.1ea831dd7938@nixpkgs.nixlore.dev>
References: <588157@nixpkgs.nixlore.dev> <588157.patch.1ea831dd7938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588157#discussion_r4573615181
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/progress-tracker/package.nix b/pkgs/by-name/pr/progress-tracker/package.nix
> @@ -24,7 +26,19 @@ stdenv.mkDerivation (finalAttrs: {
>      fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    # TODO: Drop that whenever a a new version > 1.7.3 comes out.
> +    # Include fix only on main.

What do you mean by this?
