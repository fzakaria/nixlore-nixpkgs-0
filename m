From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/alsa-ucm-conf
Date: Fri, 19 Jun 2026 00:34:03 +0000
Message-ID: <533038.c4747243493@nixpkgs.nixlore.dev>
In-Reply-To: <533038@nixpkgs.nixlore.dev>
References: <533038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533038#issuecomment-4747243493
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi yshui, thanks for your work on picom!

you are able to override the UCM configs for pipewire / wireplumber using an env var. there are some examples below:

https://github.com/Jovian-Experiments/Jovian-NixOS/blob/development/modules/devices/steamdeck/sound.nix#L33
https://gitlab.com/fazzi/nixohess/-/blob/5494da2e09b003d0f2a9112696838be3a359b3b2/hosts/fazziPC/evo4.nix

had to do the same as I got a new audient evo 4 interface which has a UCM config available but not merged into nixpkgs just yet. hopefully this is enough for your usecase :)
