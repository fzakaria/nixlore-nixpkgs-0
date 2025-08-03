From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vital: missing icon and desktop file
Date: Sun, 03 Aug 2025 23:22:27 +0000
Message-ID: <430221.c3148769347@nixpkgs.nixlore.dev>
In-Reply-To: <430221@nixpkgs.nixlore.dev>
References: <430221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430221#issuecomment-3148769347
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, good question.

I think one way to do this could be to change the source we're using for the vital installer to be the .deb file directly.

https://github.com/NixOS/nixpkgs/blob/0cdc40cf84f7cb893ef32cc619283d71385a812d/pkgs/by-name/vi/vital/package.nix#L22-L24

Right now, we're getting `VitalInstaller.zip`, but all it takes to get the .deb file is to point it at `VitalInstaller.deb`.

I think changing it and reworking the package a bit (to handle a .deb) is all it would take. I don't have the time to work on this right now, but if you submit a PR I'll review it!
