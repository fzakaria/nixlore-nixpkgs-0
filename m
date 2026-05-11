From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Navidrome: music folder requres admin / sudo to write into
Date: Mon, 11 May 2026 13:28:18 +0000
Message-ID: <518944.c4421139066@nixpkgs.nixlore.dev>
In-Reply-To: <518944@nixpkgs.nixlore.dev>
References: <518944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518944#issuecomment-4421139066
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah my mistake I forgot about protect home. Either move your music to a non-home-dir (/var/lib/music as an example) or do the suggestion in the discourse to mkforce to disabile protect home. I don't feel good about generally disabling protecthome navidrome shouldnt need that nor have that imo.
