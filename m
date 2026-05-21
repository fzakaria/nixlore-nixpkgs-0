From: "yet-another-npc" <yet-another-npc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aop: init at 0.6
Date: Thu, 21 May 2026 08:42:03 +0000
Message-ID: <522314.rc3279808577@nixpkgs.nixlore.dev>
In-Reply-To: <522314.rc3278052264@nixpkgs.nixlore.dev>
References: <522314@nixpkgs.nixlore.dev> <522314.rc3278052264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522314#discussion_r3279808577
X-GitHub-Login: yet-another-npc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ao/aop/package.nix b/pkgs/by-name/ao/aop/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  buildInputs = [ ncurses ];
> +
> +  postPatch = ''
> +
> +    substituteInPlace aop.c \
> +        --replace-fail "/usr/local/share/aop" \
> +                        "$out/share/aop"
> +

Resolved
