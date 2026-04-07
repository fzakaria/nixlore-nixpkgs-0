From: "hey2022" <hey2022@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankiAddons.anki-contanki: init at 1.0
Date: Tue, 07 Apr 2026 05:03:47 +0000
Message-ID: <507286.c4196634714@nixpkgs.nixlore.dev>
In-Reply-To: <507286@nixpkgs.nixlore.dev>
References: <507286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507286#issuecomment-4196634714
X-GitHub-Login: hey2022
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I think that approach would work, I'll try it. I originally didn't want to use the approach I had, as it's not immutable like Nix stuff usually is, but it did seem like the only reasonable solution for a sane UX before what you suggested.

Though personally, I feel that I would still be quite bothersome to have to rebuild Anki to change a config, especially iterating on the config to set keybinds that feel good (setting a new keybind and trying it out for a few cards). Is there any way that user_files could be set to be separate from the nix store as a configurable option, as I feel that unlike `config.json`, stuff in `user_files` is more state information, like how programs installed in NixOS still modify `/var/lib` or `~/.local/share`
