From: "mfukuba" <mfukuba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_4_0: 4.0.4 -> 4.0.5
Date: Wed, 20 May 2026 06:06:22 +0000
Message-ID: <522117.c4495044990@nixpkgs.nixlore.dev>
In-Reply-To: <522117@nixpkgs.nixlore.dev>
References: <522117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522117#issuecomment-4495044990
X-GitHub-Login: mfukuba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy Good point, thanks. 
Ruby 4.0.5 includes the upstream fix for [Bug #22065](https://bugs.ruby-lang.org/issues/22065) so I removed the C.UTF-8 workaround and confirmed `nix build -L .#ruby_4_0` still passes on aarch64-darwin with `LANG` unset during the Ruby build.
