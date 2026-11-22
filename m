From: "ekhh" <ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyphen: refactor, update, and add new languages
Date: Sun, 22 Nov 2026 05:23:50 +0000
Message-ID: <584346.rc4656807547@nixpkgs.nixlore.dev>
In-Reply-To: <584346.rc4644620123@nixpkgs.nixlore.dev>
References: <584346@nixpkgs.nixlore.dev> <584346.rc4644620123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584346#discussion_r4656807547
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hyphen/dictionaries.nix b/pkgs/development/libraries/hyphen/dictionaries.nix
> @@ -1,666 +1,533 @@
> [...]
> +      __structuredAttrs = true;
> +      dontBuild = true;
> +
>        src = fetchgit {
> -        url = "https://anongit.freedesktop.org/git/libreoffice/dictionaries.git";
> -        rev = "e4ad1862342d7e1365978499ca951ae4788c9dc0";
> -        hash = "sha256-sv3KnmrewE1dRxeO+TqfOjfHjoJpzJ6p8MdBDiT3Ips=";
> +        # Use the official repository.

Removed.
