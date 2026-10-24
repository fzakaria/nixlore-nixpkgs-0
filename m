From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rom: init at 0.3.1
Date: Sat, 24 Oct 2026 18:35:00 +0000
Message-ID: <578391.c6387999923@nixpkgs.nixlore.dev>
In-Reply-To: <578391@nixpkgs.nixlore.dev>
References: <578391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578391#issuecomment-6387999923
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Needed for the next version of nh https://github.com/nix-community/nh/pull/836, alternative to nix-output-monitor in rust

Nope, since we use rom _as a crate_. We _do_ also have a stand-alone CLI, but nh does not depend on this being in nixpkgs at all. :)

It'd also make sense for all of us at manic-systems, or at least @amaanq, @notashelf, and I,to be maintainers of rom as well. I suppose at some point we should create a github team for us.
