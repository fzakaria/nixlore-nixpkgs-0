From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noctalia-shell: init at 3.7.5
Date: Fri, 19 Dec 2025 18:24:55 +0000
Message-ID: <470084.rc2635922221@nixpkgs.nixlore.dev>
In-Reply-To: <470084.rc2635865123@nixpkgs.nixlore.dev>
References: <470084@nixpkgs.nixlore.dev> <470084.rc2635865123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470084#discussion_r2635922221
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noctalia-shell/package.nix b/pkgs/by-name/no/noctalia-shell/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +        libical
> +        glib.out
> +        libsoup_3
> +        json-glib
> +        gobject-introspection
> +      ]
> +    else
> +      null;

Nix uses lazy evaluation, doesn't it?
