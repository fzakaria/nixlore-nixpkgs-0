From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad: auto_connect fails due to missing $MULLVAD_RESOURCE_DIR
Date: Mon, 03 Aug 2026 16:20:07 +0000
Message-ID: <533367.c5168952937@nixpkgs.nixlore.dev>
In-Reply-To: <533367@nixpkgs.nixlore.dev>
References: <533367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533367#issuecomment-5168952937
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. We have relays.json on `pkgs.mullvad-vpn`. I didn't expect the daemon to need them. I guess the solution here is to copy over the file and maybe have them in both derivations? Or maybe it's just needed in `pkgs.mullvad`?
