From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Tue, 31 Mar 2026 08:35:30 +0000
Message-ID: <497465.rc3014366199@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3014366199
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,234 @@
> [...]
> +      comment = finalAttrs.meta.description;
> +      exec = "t3code-desktop %U";
> +      terminal = false;
> +      icon = "t3code";
> +      startupWMClass = "T3 Code";
> +      categories = [
> +        "Development"
> +      ];

I would just one line this, since we are probably not going to change it in the future, so the diff friendly multiline is not necessary.
