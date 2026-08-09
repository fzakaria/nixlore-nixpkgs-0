From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mullvad: auto_connect fails due to missing $MULLVAD_RESOURCE_DIR
Date: Sun, 09 Aug 2026 14:41:38 +0000
Message-ID: <533367.c5232080821@nixpkgs.nixlore.dev>
In-Reply-To: <533367@nixpkgs.nixlore.dev>
References: <533367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533367#issuecomment-5232080821
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes. That's the old build which is no longer used. `mullvad-vpn` does not have `bin/mullvad-daemon`.

I've been having a minor issue that might have the same cause as this one. I will investigate the build and see how we can bundle the relay files with the daemon and not the GUI.
