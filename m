From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayfire: 0.9.0 -> 0.10.0
Date: Tue, 02 Sep 2025 12:06:52 +0000
Message-ID: <439439.rc2315880384@nixpkgs.nixlore.dev>
In-Reply-To: <439439.patch.1c1009114f15@nixpkgs.nixlore.dev>
References: <439439@nixpkgs.nixlore.dev> <439439.patch.1c1009114f15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439439#discussion_r2315880384
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
> @@ -24,18 +24,22 @@
>    pango,
>    nlohmann_json,
>    xorg,
> +  yyjson,
> +  wlroots_0_19,

FYI: you're supposed to change that in all-packages.nix

It's currently set to wlroots_0_17
