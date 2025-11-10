From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btop: colour theme resets when older btop is deleted
Date: Mon, 10 Nov 2025 14:11:22 +0000
Message-ID: <460344.c3511910418@nixpkgs.nixlore.dev>
In-Reply-To: <460344@nixpkgs.nixlore.dev>
References: <460344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460344#issuecomment-3511910418
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean… yeah? But this doesn't happen on any distro that implements the FHS, because the locations of everything `btop`-related is gonna stay the same between updates.

Edit: So the behaviour of `btop` needs to be expanded so the selected theme can be saved & looked up relative to the executable. Or some other kind of recovery. Fighting the program all the time is annoying…
