From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/home-assistant: open sonos component specific ports when in use and openFirewall is true
Date: Thu, 19 Mar 2026 23:04:45 +0000
Message-ID: <497705.rc2963175999@nixpkgs.nixlore.dev>
In-Reply-To: <497705.patch.02080bb9b191@nixpkgs.nixlore.dev>
References: <497705@nixpkgs.nixlore.dev> <497705.patch.02080bb9b191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497705#discussion_r2963175999
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix

This option is not a great fit. I wouldn't want to allow 8123 to listen publicly, but I would want component requirements to be met.

Tying these together like that is not a great idea. Maybe we should just repurpose it and update the description, but I'm sure that will affect some users, who for some reason are not using the reverse proxy. *sigh*.
