From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems: add xtensa + esp
Date: Tue, 07 Jul 2026 12:53:42 +0000
Message-ID: <537158.rc3536569060@nixpkgs.nixlore.dev>
In-Reply-To: <537158.patch.c0f17718adab@nixpkgs.nixlore.dev>
References: <537158@nixpkgs.nixlore.dev> <537158.patch.c0f17718adab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537158#discussion_r3536569060
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -228,6 +228,11 @@ rec {
>      libc = "newlib";
>    };
>  
> +  xtensa-esp-elf = {
> +    config = "xtensa-esp-elf";

Not xtensa-unknown-elf, which seems to be the canonical GNU triple?
