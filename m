From: "RoGreat" <RoGreat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: 1.22.8 -> 2.0.6
Date: Mon, 20 Jul 2026 04:35:15 +0000
Message-ID: <543611.c5018826841@nixpkgs.nixlore.dev>
In-Reply-To: <543611@nixpkgs.nixlore.dev>
References: <543611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543611#issuecomment-5018826841
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's something to do with the shell environment? This line here: `mktemp: failed to create directory via template ‘/tmp/nix-shell-77650-1133003867/winetricks.XXXXXXXX’: No such file or directory`.

Yes that's the issue. Trying it within `nixpkgs-review` causes this issue. Might need to nix build it or do something like `nix profile add github:RoGreat/nixpkgs/faugus-launcher#faugus-launcher`
