From: "JeffDess" <JeffDess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openconnect: add update script
Date: Thu, 15 Jan 2026 14:44:32 +0000
Message-ID: <480375.rc2694670014@nixpkgs.nixlore.dev>
In-Reply-To: <480375.rc2694629067@nixpkgs.nixlore.dev>
References: <480375@nixpkgs.nixlore.dev> <480375.rc2694629067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480375#discussion_r2694670014
X-GitHub-Login: JeffDess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/common.nix b/pkgs/tools/networking/openconnect/common.nix
> @@ -1,8 +1,4 @@
> -{
> -  version,
> -  src,
> -}:
> -
> +_:

Agreed, at first I implemented this merge, but then I kept both files separate merely to keep history. I will merge everything into `default.nix`.
