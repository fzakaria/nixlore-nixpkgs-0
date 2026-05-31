From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qui: serve config from the Nix store
Date: Sun, 31 May 2026 15:52:02 +0000
Message-ID: <525437.c4587211654@nixpkgs.nixlore.dev>
In-Reply-To: <525437@nixpkgs.nixlore.dev>
References: <525437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525437#issuecomment-4587211654
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good move to do away with the `install` part. Personally I was thinking about symlinking the config into the data directory using tmpfiles. What do you think about that approach?

When only a config file path is passed to `qui serve`, where are the other files stored. It cannot be next to the config, since it is in the nix store. Maybe `~/.config/qui`?
