From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd: 2.0.15 -> 2.0.16 (Fix regression in 2.0.15 preventing any updates)
Date: Fri, 12 Sep 2025 11:06:02 +0000
Message-ID: <442316.rc2343868628@nixpkgs.nixlore.dev>
In-Reply-To: <442316.patch.5bb80d520701@nixpkgs.nixlore.dev>
References: <442316@nixpkgs.nixlore.dev> <442316.patch.5bb80d520701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442316#discussion_r2343868628
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fw/fwupd/add-option-for-installation-sysconfdir.patch b/pkgs/by-name/fw/fwupd/add-option-for-installation-sysconfdir.patch
> @@ -1,72 +1,63 @@
> -commit 448e265ad3fef9a5ef0ff57593dd5a9164118852
> -Author: r-vdp <ramses@well-founded.dev>
> -Date:   Tue Oct 15 11:46:38 2024 +0200
> -
> -    Add option for installation sysconfdir

Do we need this? I guess you have this commit in your repo and can use that to reapply?
