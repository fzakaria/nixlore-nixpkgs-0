From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obsidian: pin electron to 39; add prince213 as maintainer
Date: Sat, 18 Apr 2026 09:14:22 +0000
Message-ID: <510075.rc3104919505@nixpkgs.nixlore.dev>
In-Reply-To: <510075.rc3104677719@nixpkgs.nixlore.dev>
References: <510075@nixpkgs.nixlore.dev> <510075.rc3104677719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510075#discussion_r3104919505
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ob/obsidian/package.nix b/pkgs/by-name/ob/obsidian/package.nix
> @@ -3,7 +3,7 @@
>    fetchurl,
>    lib,
>    makeWrapper,
> -  electron,
> +  electron_39, # https://github.com/NixOS/nixpkgs/pull/510075

You're right, this only work when electron is not present at default, which is not the case here where it's defined as electron_41.

Let's just keep the current way then.
