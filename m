From: "OldUser101" <OldUser101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] impactor: init at 2.6.0
Date: Sat, 29 Aug 2026 15:18:10 +0000
Message-ID: <547597.rc3886927936@nixpkgs.nixlore.dev>
In-Reply-To: <547597.patch.9738548d822f@nixpkgs.nixlore.dev>
References: <547597@nixpkgs.nixlore.dev> <547597.patch.9738548d822f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547597#discussion_r3886927936
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/impactor/package.nix b/pkgs/by-name/im/impactor/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    openssl
> +    pango
> +    usbmuxd
> +    zenity
> +    zlib
> +  ];
> +
> +  propaguatedBuildInputs = [

I don't think any propagated inputs are needed here, especially since there's a typo in `propagated`; none of them currently have any effect at all.
