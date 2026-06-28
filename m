From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glib: fix build on Darwin
Date: Sun, 28 Jun 2026 16:55:04 +0000
Message-ID: <536363.rc3488219537@nixpkgs.nixlore.dev>
In-Reply-To: <536363.rc3488212992@nixpkgs.nixlore.dev>
References: <536363@nixpkgs.nixlore.dev> <536363.rc3488212992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536363#discussion_r3488219537
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
> @@ -24,6 +24,8 @@
>    gi-docgen,
>    # use util-linuxMinimal to avoid circular dependency (util-linux, systemd, glib)
>    util-linuxMinimal ? null,
> +  # TODO: Clean up on `staging`.

It won’t be necessary after https://github.com/NixOS/nixpkgs/pull/536365/changes/aa4638ce9f0d959dbeb3d515e1bf4c96faa126b1.
