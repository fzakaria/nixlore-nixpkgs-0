From: "Michael-C-Buckley" <Michael-C-Buckley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/dms-greeter:_added_mango_and_miracle-wm_a?= =?utf-8?q?s_supported_compositor=E2=80=A6?=
Date: Mon, 11 May 2026 10:55:39 +0000
Message-ID: <517703.rc3218303893@nixpkgs.nixlore.dev>
In-Reply-To: <517703.rc3216599941@nixpkgs.nixlore.dev>
References: <517703@nixpkgs.nixlore.dev> <517703.rc3216599941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517703#discussion_r3218303893
X-GitHub-Login: Michael-C-Buckley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/dms-greeter.nix b/nixos/modules/services/display-managers/dms-greeter.nix
> @@ -123,6 +135,8 @@ in
>            "niri"
>            "hyprland"
>            "sway"
> +          "mango"

Ah, got tricked because `programs.mango` is what the mango flake has, fixed to reflect the nixpkgs official one.
