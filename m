From: "erics118" <erics118@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker-sbx: fix the update script, 0.34.0 -> 0.37.0
Date: Tue, 14 Jul 2026 04:35:56 +0000
Message-ID: <541547.rc3576045393@nixpkgs.nixlore.dev>
In-Reply-To: <541547.patch.a53373268680@nixpkgs.nixlore.dev>
References: <541547@nixpkgs.nixlore.dev> <541547.patch.a53373268680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541547#discussion_r3576045393
X-GitHub-Login: erics118
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-sbx/package.nix b/pkgs/by-name/do/docker-sbx/package.nix
> @@ -14,27 +14,30 @@
>    versionCheckHook,
>    nix-update-script,

We can remove this now that it's unused
