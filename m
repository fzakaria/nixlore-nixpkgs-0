From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glib: fix build on Darwin
Date: Sun, 28 Jun 2026 16:50:04 +0000
Message-ID: <536363.rc3488212992@nixpkgs.nixlore.dev>
In-Reply-To: <536363.patch.b799c7b11402@nixpkgs.nixlore.dev>
References: <536363@nixpkgs.nixlore.dev> <536363.patch.b799c7b11402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536363#discussion_r3488212992
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
> @@ -24,6 +24,8 @@
>    gi-docgen,
>    # use util-linuxMinimal to avoid circular dependency (util-linux, systemd, glib)
>    util-linuxMinimal ? null,
> +  # TODO: Clean up on `staging`.

What is there to clean up here?
