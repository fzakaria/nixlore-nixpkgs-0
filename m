From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-notes: mention ibus change for GNOME 49
Date: Thu, 25 Dec 2025 09:44:35 +0000
Message-ID: <473947.rc2646803277@nixpkgs.nixlore.dev>
In-Reply-To: <473947.rc2646378461@nixpkgs.nixlore.dev>
References: <473947@nixpkgs.nixlore.dev> <473947.rc2646378461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473947#discussion_r2646803277
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -17,6 +17,7 @@
>    - GDM now allows multiple seats, which is useful for e.g. remote logins. Though we currently [limit this to five greeter instances](https://github.com/NixOS/nixpkgs/issues/458058).
>    - `papers` document viewer is now installed by default, replacing `evince`. Though we still include `evince` transitively by `sushi` (quick previewer used by Files/Nautilus) You can disable either using [](#opt-environment.gnome.excludePackages) and restore `evince` with [](#opt-programs.evince.enable).
>    - `showtime` video player is now installed by default, replacing `totem`. You can disable it using [](#opt-environment.gnome.excludePackages) and restore `totem` with [](#opt-environment.systemPackages).
> +  - ibus now enabled by default, to ensure that dead keys continue to work like in GNOME <= 48.

@limwa: I updated the message. I wasn't sure if the last suggestion was something I should act upon or not. (Since the entry is under GNOME 49 I felt it was natural to say GNOME <= 48. But I don't have a strong opinion here.)
