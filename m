From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atuin: add system-wide atuin program option
Date: Mon, 13 Apr 2026 11:50:26 +0000
Message-ID: <498887.c4236144938@nixpkgs.nixlore.dev>
In-Reply-To: <498887@nixpkgs.nixlore.dev>
References: <498887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498887#issuecomment-4236144938
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, home-manager supports daemon on macOS using launchd. https://github.com/nix-community/home-manager/blob/287f84846c1eb3b72c986f5f6bebcff0bd67440d/modules/programs/atuin.nix#L291-L303

My only other concerns are that this will (I believe) not work correctly with the root user, as systemd user units do not run for root. home-manager also suffers this problem, but it would be great if we could solve it here.
