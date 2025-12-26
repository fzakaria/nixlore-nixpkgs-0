From: "dnr" <dnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix write_version_suffix with --file
Date: Fri, 26 Dec 2025 23:07:30 +0000
Message-ID: <474438.c3693459181@nixpkgs.nixlore.dev>
In-Reply-To: <474438@nixpkgs.nixlore.dev>
References: <474438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474438#issuecomment-3693459181
X-GitHub-Login: dnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it looks like doing it that way basically subsumes the need for find-file since the default `<nixpkgs/nixos>` performs that already, so I just switched to that. I modeled the code on some of the other ones in nix.py. Does that look about right?

It builds my system without error messages.
