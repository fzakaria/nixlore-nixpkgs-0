From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] aliases: adjust warnings
Date: Mon, 03 Nov 2025 14:49:16 +0000
Message-ID: <456527.c3480942186@nixpkgs.nixlore.dev>
In-Reply-To: <456527@nixpkgs.nixlore.dev>
References: <456527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456527#issuecomment-3480942186
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it really preferable to make it so accessing a flake input goes from:

`inputs.foo.packages.${pkgs.system}.default`
to
`inputs.foo.packages.${pkgs.stdenv.hostPlatform.system}.default`?

Maybe I'm misunderstanding this PR. I just think this is going to be unnecessarily annoying for most people.
