From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.pentatonic-nvim: init at 0-unstable-2026-10-31
Date: Sun, 01 Nov 2026 00:06:53 +0000
Message-ID: <581501.rc4433776464@nixpkgs.nixlore.dev>
In-Reply-To: <581501@nixpkgs.nixlore.dev>
References: <581501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581501#discussion_r4433776464
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -9261,6 +9261,12 @@
>      name = "Fang-Pen Lin";
>      keys = [ { fingerprint = "7130 3454 A7CD 0F0A 941A  F9A3 2A26 9964 AD29 2131"; } ];
>    };
> +  farbzen = {

You did not add yourself as a maintainer of the package. Also, FYI, you don't have to add yourself; the plugin will be maintained by our team, and adding yourself will just ping you on every `vimPlugins` update.
