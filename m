From: "zacharyarnaise" <zacharyarnaise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ly: add support for auto-login
Date: Tue, 13 Jan 2026 13:20:06 +0000
Message-ID: <473013.rc2686406895@nixpkgs.nixlore.dev>
In-Reply-To: <473013.rc2661047583@nixpkgs.nixlore.dev>
References: <473013@nixpkgs.nixlore.dev> <473013.rc2661047583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473013#discussion_r2686406895
X-GitHub-Login: zacharyarnaise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -37,6 +38,7 @@ let
>      shutdown_cmd = "/run/current-system/systemd/bin/systemctl poweroff";
>      restart_cmd = "/run/current-system/systemd/bin/systemctl reboot";
>      service_name = "ly";
> +    auto_login_service = "ly-autologin";

I noticed you resolved your previous comment but not this one, is there anything preventing this PR to move forward? Thanks!
