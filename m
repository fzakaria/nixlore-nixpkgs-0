From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura: unsupported wayland-1.26.0 dependency on mac
Date: Mon, 23 Nov 2026 18:50:53 +0000
Message-ID: <592029.c7110739311@nixpkgs.nixlore.dev>
In-Reply-To: <592029@nixpkgs.nixlore.dev>
References: <592029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592029#issuecomment-7110739311
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by #591085. `nix-instantiate --argstr system 'aarch64-darwin' -A zathura` works on latest master on my machine.
