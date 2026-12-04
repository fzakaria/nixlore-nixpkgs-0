From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/librechat: add localDB.enable/localDB.name options
Date: Fri, 04 Dec 2026 08:57:02 +0000
Message-ID: <564312.c7406638027@nixpkgs.nixlore.dev>
In-Reply-To: <564312@nixpkgs.nixlore.dev>
References: <564312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564312#issuecomment-7406638027
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i am hesitantly giving this an LGTM, but I am unfamiliar with how we normally deal with deprecating options in favour of another; if anyone has any experience or references on this, please feel free to chime in

I think is better to use https://noogle.dev/f/lib/modules/mkRenamedOptionModule/ instead of hard assertions

Example: https://github.com/NixOS/nixpkgs/blob/c555305170f8bdcc9d420912c04cdf3d6d61d08c/nixos/modules/config/ldap.nix#L324-L329

@oeilvert1997 You need rebase you're work
