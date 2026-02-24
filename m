From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: make --diff works with 'dry-activate'
Date: Tue, 24 Feb 2026 22:45:09 +0000
Message-ID: <493808.c3955155374@nixpkgs.nixlore.dev>
In-Reply-To: <493808@nixpkgs.nixlore.dev>
References: <493808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493808#issuecomment-3955155374
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks good to me, if we don't want to issue a warning on `--diff` being a no-op if `build_and_activate_system` is never called (e.g. in `nixos-rebuild repl`)

I will do some tests shortly to look for unintended behavior just in case
