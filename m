From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aliases: remove outdated comment
Date: Thu, 21 May 2026 16:27:08 +0000
Message-ID: <522700.rc3282745523@nixpkgs.nixlore.dev>
In-Reply-To: <522700.patch.3e53789295f5@nixpkgs.nixlore.dev>
References: <522700@nixpkgs.nixlore.dev> <522700.patch.3e53789295f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522700#discussion_r3282745523
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -2,7 +2,6 @@ lib: self: super:
>  
>  ### Deprecated aliases - for backward compatibility
>  ### Please maintain this list in ASCIIbetical ordering.

We could replace this line with something like: Order maintained by keep-sorted
