From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immichframe: init at 1.0.29.0, nixos/immichframe: init module
Date: Fri, 10 Jul 2026 18:42:36 +0000
Message-ID: <463563.c4938447965@nixpkgs.nixlore.dev>
In-Reply-To: <463563@nixpkgs.nixlore.dev>
References: <463563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463563#issuecomment-4938447965
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there some requirement in NixOS for services to be hardened? I'm not opposed to it*, but [unwritten rules should be written](https://github.com/NixOS/nixpkgs/issues/387072).

*Although I do not like the current approach of "copy a bunch of hardening knobs from some other module, and turn off the ones that cause issues". This doesn't seem to be a sane approach to the problem.
