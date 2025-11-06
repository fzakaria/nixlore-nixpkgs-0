From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libbluray: 1.3.4 -> 1.4.0
Date: Thu, 06 Nov 2025 19:49:27 +0000
Message-ID: <455710.rc2500591860@nixpkgs.nixlore.dev>
In-Reply-To: <455710.patch.a0b8c3e88ab5@nixpkgs.nixlore.dev>
References: <455710@nixpkgs.nixlore.dev> <455710.patch.a0b8c3e88ab5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455710#discussion_r2500591860
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7284,6 +7284,8 @@ with pkgs;
>        }
>    );
>  
> +  libbluray-full = libbluray.variants.full;

Normally these things are done with `pkgs/by-name` -- see for instance

https://github.com/NixOS/nixpkgs/blob/9ede257e039202d04295f9429660b12d66731e88/pkgs/by-name/ne/netbird-signal/package.nix#L1-L5

There are a few downsides to this (@emilazy can re-write the essay on that) but they're being worked on. I do prefer it to adding more stuff to `all-packages.nix`.
