From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave.withPackages: fix null reference on darwin
Date: Fri, 03 Oct 2025 02:11:06 +0000
Message-ID: <447122.c3363895375@nixpkgs.nixlore.dev>
In-Reply-To: <447122@nixpkgs.nixlore.dev>
References: <447122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447122#issuecomment-3363895375
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know, I was hoping you might have some idea as to why -- the "darwin: shell" job just gets cancelled after 15 minutes. It looks like it's not being picked up by a CI runner.

FWIW, `octave.withPackages (ps: [ps.doctest])` and `octave.tests` are working for me on my `x86_64-linux` and `aarch64-darwin` machines.
