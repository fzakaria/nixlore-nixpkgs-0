From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/polkit: systemd-homed user session is not recognized
Date: Sun, 27 Sep 2026 08:37:45 +0000
Message-ID: <488811.c5854261600@nixpkgs.nixlore.dev>
In-Reply-To: <488811@nixpkgs.nixlore.dev>
References: <488811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488811#issuecomment-5854261600
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this was actually caused by polkit restarting, and thus not knowing about my user's session. Closing
