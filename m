From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.formats.toml: strings are generated in single quotes, which isn't recognized by some programs
Date: Mon, 27 Apr 2026 12:25:09 +0000
Message-ID: <513610.c4326933262@nixpkgs.nixlore.dev>
In-Reply-To: <513610@nixpkgs.nixlore.dev>
References: <513610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513610#issuecomment-4326933262
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It takes `''` as a literal while `""` respects the escapes.

isn't that the whole point? because, for example, in my Starship config i supply values unescaped (only with Nix-related escapes), and they generate properly: escaped in double quotes (with Remarshal), unescaped in single quotes (with Go-toml)
