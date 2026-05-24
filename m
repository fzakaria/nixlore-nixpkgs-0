From: "mesalon" <mesalon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub: Missing dependency causes Windows Build Support to fail installing
Date: Sun, 24 May 2026 14:54:06 +0000
Message-ID: <500218.c4529072122@nixpkgs.nixlore.dev>
In-Reply-To: <500218@nixpkgs.nixlore.dev>
References: <500218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500218#issuecomment-4529072122
X-GitHub-Login: mesalon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here, when installing Windows build support. Fixed by launching from `nix-shell -p p7zip --run "unityhub"`
