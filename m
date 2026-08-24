From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cherry-studio: 1.9.11 -> 2.2.3
Date: Mon, 24 Aug 2026 11:24:45 +0000
Message-ID: <554221.rc3842997252@nixpkgs.nixlore.dev>
In-Reply-To: <554221.patch.31c6c6666ac7@nixpkgs.nixlore.dev>
References: <554221@nixpkgs.nixlore.dev> <554221.patch.31c6c6666ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554221#discussion_r3842997252
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/cherry-studio/package.nix b/pkgs/by-name/ch/cherry-studio/package.nix
> @@ -3,9 +3,9 @@
>    stdenv,
>    fetchFromGitHub,
>    fetchPnpmDeps,
> -  electron_40,
> +  electron_41,

Electron 41 will be marked as insecure soon. See #555100.
