From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryubing-canary: init at 1.3.309
Date: Fri, 12 Jun 2026 10:43:12 +0000
Message-ID: <520808.rc3402698673@nixpkgs.nixlore.dev>
In-Reply-To: <520808.patch.7e17188e3b9e@nixpkgs.nixlore.dev>
References: <520808@nixpkgs.nixlore.dev> <520808.patch.7e17188e3b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520808#discussion_r3402698673
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ry/ryubing-canary/package.nix b/pkgs/by-name/ry/ryubing-canary/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +      Ryubing is the community-maintained fork of Ryujinx, the Nintendo Switch
> +      emulator originally created by gdkchan. The canary branch contains
> +      in-progress fixes that are not yet in stable releases (for example, the
> +      audio renderer fix required by certain titles). Canary builds are
> +      published per-commit; this package pins a specific snapshot.
> +    '';
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ swofty ];

You can add me as `jk` to maintainers if you'd like
