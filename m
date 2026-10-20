From: "PRESFIL" <PRESFIL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire-module-xrdp: init at 0.2
Date: Tue, 20 Oct 2026 06:54:33 +0000
Message-ID: <566658.rc4322249731@nixpkgs.nixlore.dev>
In-Reply-To: <566658.patch.a0b3eebab416@nixpkgs.nixlore.dev>
References: <566658@nixpkgs.nixlore.dev> <566658.patch.a0b3eebab416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566658#discussion_r4322249731
X-GitHub-Login: PRESFIL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipewire-module-xrdp/package.nix b/pkgs/by-name/pi/pipewire-module-xrdp/package.nix

Don't think, that `pactl` is part of `pipewire`:

- https://nixos.wiki/wiki/PipeWire#pactl_not_found

However, it's unclear how important it is to have `pactl` installed. Perhaps this functionality is optional.
