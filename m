From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ergochat: ergochat module defaults to opening the 6667 port
Date: Sat, 28 Feb 2026 13:39:13 +0000
Message-ID: <494626.c3977180636@nixpkgs.nixlore.dev>
In-Reply-To: <494626@nixpkgs.nixlore.dev>
References: <494626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494626#issuecomment-3977180636
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using mkForce to disable the default config is the intended usecase here. otherwise setting any config options overrides the whole default config and our intention was to have a minimal runable irc instance. Maybe running the encrypted connection by default and disable the plaintext could be a better default, but not sure it is applicable in all scenarios.
