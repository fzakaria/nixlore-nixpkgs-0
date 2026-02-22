From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kraft-invoicing: init at 2.0.0
Date: Sun, 22 Feb 2026 09:25:35 +0000
Message-ID: <492567.rc2837438222@nixpkgs.nixlore.dev>
In-Reply-To: <492567@nixpkgs.nixlore.dev>
References: <492567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492567#discussion_r2837438222
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/misc/kraft/default.nix b/pkgs/kde/misc/kraft/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    ktexttemplate
> +    akonadi
> +    akonadi-contacts
> +  ];
> +
> +  meta = {
> +    license = lib.licenses.gpl2Plus;
> +    teams = [ ];

Remove the empty `team` attribute
