From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim-unwrapped: fails to launch on aarch64-linux
Date: Mon, 20 Apr 2026 15:01:41 +0000
Message-ID: <511755.c4281936826@nixpkgs.nixlore.dev>
In-Reply-To: <511755@nixpkgs.nixlore.dev>
References: <511755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511755#issuecomment-4281936826
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

starts fine here. Try `nix run github:NixOS/nixpkgs/b035e3d#neovim -- --clean`.

Not sure what `no editor frame is spawned anymore` mean but seems like your config may be the culprit
