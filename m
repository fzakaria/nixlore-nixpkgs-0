From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] badgemagic: init
Date: Mon, 02 Feb 2026 13:59:43 +0000
Message-ID: <476781.c3835302004@nixpkgs.nixlore.dev>
In-Reply-To: <476781@nixpkgs.nixlore.dev>
References: <476781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476781#issuecomment-3835302004
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, it seems like the `mainProgram` is actually called just `badgemagic`. This is how the upstream documentation wants it, and it seems to also be the actual layout:
```
╭─linus@stickerbox ~/code 
╰─$ nix run nixpkgs#badgemagic-rs                                                                                            
error: unable to execute '/nix/store/3g3mg5sz9adw5p2bzgqsw0ggbd2jxrh6-badgemagic-rs-0.1.0-unstable-2025-07-15/bin/badgemagic-rs': No such file or directory
╭─linus@stickerbox ~/code 
╰─$ /nix/store/3g3mg5sz9adw5p2bzgqsw0ggbd2jxrh6-badgemagic-rs-0.1.0-unstable-2025-07-15/bin/badgemagic --version
badgemagic 0.1.0-git.unknown
```
