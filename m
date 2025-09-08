From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/music-assistant: declared providers not installed due to missing dependencies
Date: Mon, 08 Sep 2025 13:34:59 +0000
Message-ID: <441144.c3266357850@nixpkgs.nixlore.dev>
In-Reply-To: <441144@nixpkgs.nixlore.dev>
References: <441144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441144#issuecomment-3266357850
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, Installing snapserver was fixed in 9cc767c060f7016e0c58660dbf390e5ea2e2b931. The workaround would be to set `systemd.services.music-assistant.path = [ pkgs.snapserver ]` until that change reaches you.

Second, we don't yet have all the dependencies packaged up for all the providers, see https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/mu/music-assistant/providers.nix.
