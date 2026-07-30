From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/dms-greeter: crashes on startup
Date: Thu, 30 Jul 2026 01:38:15 +0000
Message-ID: <546897.c5125337265@nixpkgs.nixlore.dev>
In-Reply-To: <546897@nixpkgs.nixlore.dev>
References: <546897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546897#issuecomment-5125337265
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, thanks I had to set `configHome` for the module to work. Maybe that can be added as an assertion so that users don't forget?

It wasn't supposed to be necessary, although _wanted_ since it copies your customization over, it is a bug to crash if it's not set.
