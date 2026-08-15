From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutter: apply patch to fix HDR with 50.4
Date: Sat, 15 Aug 2026 14:25:11 +0000
Message-ID: <552942.rc3789539804@nixpkgs.nixlore.dev>
In-Reply-To: <552942.rc3789285310@nixpkgs.nixlore.dev>
References: <552942@nixpkgs.nixlore.dev> <552942.rc3789285310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552942#discussion_r3789539804
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
> @@ -184,6 +184,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ]))
>    ];
>  
> +  patches = [ ./revert-hdr-metadata.patch ];

Ah thanks, I was wondering if there wasn't a way to do it like this, cool. Will change that later when home.
