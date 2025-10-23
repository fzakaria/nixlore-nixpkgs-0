From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] iio-niri: init at 1.2.1
Date: Thu, 23 Oct 2025 08:08:06 +0000
Message-ID: <454551.rc2454281835@nixpkgs.nixlore.dev>
In-Reply-To: <454551.rc2454098474@nixpkgs.nixlore.dev>
References: <454551@nixpkgs.nixlore.dev> <454551.rc2454098474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454551#discussion_r2454281835
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -240,6 +240,7 @@
>    ./programs/iay.nix
>    ./programs/iftop.nix
>    ./programs/iio-hyprland.nix
> +  ./programs/iio-niri.nix

I think it's fine to squash them, but I have seen people do it differently. The rule of thumb is that each commit should be a separate logical change, but some consider the updating of release notes to be the same logical change as the code that warranted the release note.
