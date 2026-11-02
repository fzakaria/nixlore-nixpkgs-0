From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailcap: use new upstream source
Date: Mon, 02 Nov 2026 11:56:04 +0000
Message-ID: <581377.c6576521152@nixpkgs.nixlore.dev>
In-Reply-To: <581377@nixpkgs.nixlore.dev>
References: <581377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581377#issuecomment-6576521152
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (it feels like the update script could be simplified, but i can't figure out how to make nix-update handle versions correctly, so i think this is fine)

Thanks for checking: I opted not to mess with what's there after confirming it wasn't broken (if nix-update works the way I think it does, I suspect it'd need a variant of `--version-regex` that takes a replacement pattern to support this package cleanly, so you could do something like `--version-replace 'r(.*)-(.*)-(.*)' '\1.\2.\3'`)... Without that I didn't see substantial room for improvement, assuming code-golfing sed doesn't count).
