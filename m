From: "tye-exe" <tye-exe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-lsp: init at 0.1.18
Date: Wed, 04 Mar 2026 12:17:10 +0000
Message-ID: <447175.c3997192449@nixpkgs.nixlore.dev>
In-Reply-To: <447175@nixpkgs.nixlore.dev>
References: <447175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447175#issuecomment-3997192449
X-GitHub-Login: tye-exe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've used @beeb s example to base mine on.
There's one consideration that I have found so far. Amber-lsp puts log files in `/tmp/amber-lsp` (the `/tmp` part can be changed by setting the `$TMPDIR` environment variable. I am not sure if this is an issue or acceptable behaviour.
