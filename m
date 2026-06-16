From: "noahgitsham" <noahgitsham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: wrapper drops TZDIR causing applications to fail to parse time zone
Date: Tue, 16 Jun 2026 23:04:10 +0000
Message-ID: <526193.c4724343343@nixpkgs.nixlore.dev>
In-Reply-To: <526193@nixpkgs.nixlore.dev>
References: <526193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526193#issuecomment-4724343343
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsetting LD_LIBRARY_PATH also completely breaks Jack clients on pipewire, as `services.pipewire.jack.enable` [requires it to be set](https://github.com/NixOS/nixpkgs/blob/a0374025a863d007d98e3297f6aa46cc3141c2f0/nixos/modules/services/desktops/pipewire/pipewire.nix#L442), unless I'm misunderstanding something.
