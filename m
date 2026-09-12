From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cachix on (aarch64-)darwin
Date: Sat, 12 Sep 2026 13:30:55 +0000
Message-ID: <562481.c5646193213@nixpkgs.nixlore.dev>
In-Reply-To: <562481@nixpkgs.nixlore.dev>
References: <562481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562481#issuecomment-5646193213
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely cause is https://github.com/NixOS/nixpkgs/pull/555317, unfortunately Nix that fixed this is not yet supported by the Rust bindings. Will see what's the best fix.
