From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nixos/dms-greeter:_added_mango_and_miracle-wm_a?= =?utf-8?q?s_supported_compositor=E2=80=A6?=
Date: Mon, 11 May 2026 05:51:39 +0000
Message-ID: <517703.rc3216599941@nixpkgs.nixlore.dev>
In-Reply-To: <517703.patch.8c49060c4506@nixpkgs.nixlore.dev>
References: <517703@nixpkgs.nixlore.dev> <517703.patch.8c49060c4506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517703#discussion_r3216599941
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/dms-greeter.nix b/nixos/modules/services/display-managers/dms-greeter.nix
> @@ -123,6 +135,8 @@ in
>            "niri"
>            "hyprland"
>            "sway"
> +          "mango"

I verified that the option here is [`mangowc`](https://search.nixos.org/options?channel=unstable&query=mango), not `mango`. Luckily, the `dms-greeter` script accepts `mangowc` too.
