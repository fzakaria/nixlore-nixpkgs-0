From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Fri, 31 Jul 2026 18:21:12 +0000
Message-ID: <547296.c5146150607@nixpkgs.nixlore.dev>
In-Reply-To: <547296@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#issuecomment-5146150607
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still works for me. Maybe you have another mod manager that overrides the `amethystmodmanager-nxm.desktop` in `~/.local/share/applications`? Or is that malformed?  Also make sure it's on the PATH. I see it's not set to the nix store absolute path (we don't want to continually overwrite the nxm .desktop shortcut)
