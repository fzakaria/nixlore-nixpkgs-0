From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Sun, 02 Aug 2026 02:51:44 +0000
Message-ID: <498572.rc3697489021@nixpkgs.nixlore.dev>
In-Reply-To: <498572.patch.25855500341b@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev> <498572.patch.25855500341b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#discussion_r3697489021
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -972,7 +1006,8 @@ let
>          use_pulseaudio = true;
>          link_pulseaudio = true;
>        }
> -      // lib.optionalAttrs ungoogled (lib.importTOML ./ungoogled-flags.toml)

shouldn't we delete `ungoogled-flags.toml` since it seems to be replaced by `./variants/ungoogled/flags.toml` ?
