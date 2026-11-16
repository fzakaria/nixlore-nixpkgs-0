From: "kleinbem" <kleinbem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omasnap: init at 1.26.3
Date: Mon, 16 Nov 2026 02:28:20 +0000
Message-ID: <587644.c6905620779@nixpkgs.nixlore.dev>
In-Reply-To: <587644@nixpkgs.nixlore.dev>
References: <587644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587644#issuecomment-6905620779
X-GitHub-Login: kleinbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Omarchy has about 47k stars and omasnap is its default screenshot tool (580 stars on its own). On the Nix side, GitHub code search finds omasnap built in about 20 repos that aren't mine: the Omarchy ports people actually use (henrysipp/omarchy-nix with ~840 stars, olafkfreund/nixarchy, zicochaos/omarchy-nix), a standalone omasnap-flake, and a bunch of personal configs. Each of them packages it separately right now, so having it in nixpkgs mostly lets them drop their copies.

yechielw had a draft for it earlier (#553279), so I'm not the only one who wanted it here.
