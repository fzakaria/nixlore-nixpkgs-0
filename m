From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rofi: 1.7.9.1 -> 2.0.0
Date: Sat, 06 Sep 2025 21:03:00 +0000
Message-ID: <440189.rc2328364742@nixpkgs.nixlore.dev>
In-Reply-To: <440189.patch.76ff44562435@nixpkgs.nixlore.dev>
References: <440189@nixpkgs.nixlore.dev> <440189.patch.76ff44562435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440189#discussion_r2328364742
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
> @@ -137,6 +137,10 @@
>  
>  - `pulsemeeter` has been updated to `2.0.0`. The configuration file from older versions has to be deleted. For more information and instructions see the [v2.0.0 changelog entry](https://github.com/theRealCarneiro/pulsemeeter/releases/tag/v2.0.0).
>  
> +- `rofi` has been updated to `2.0.0`. `rofi-wayland` has been merged into `rofi` and `rofi-wayland-unwrapped` has been merged into `rofi-unwrapped`. For more information and instructions see the [v2.0.0 changelog entry](https://github.com/davatorium/rofi/releases/tag/2.0.0).
> +
> +- `rofi` has been updated to `2.0.0`. `rofi-emoji-wayland` has been merged into `rofi-emoji`. For more information and instructions see the [v2.0.0 changelog entry](https://github.com/davatorium/rofi/releases/tag/2.0.0).

For this line I think it'd be clearer to start mentioning the change, then why it changed (easier to quick-read IMO).

Something like:
```suggestion
- `rofi-emoji-wayland` has been merged into `rofi-emoji` as `rofi` has been updated to `2.0.0` and supports both X11 & Wayland.
```
