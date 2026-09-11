From: "flacks" <flacks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: fix fd leaks in the Wayland wl-clipboard backend
Date: Fri, 11 Sep 2026 00:12:49 +0000
Message-ID: <557418.c5627298567@nixpkgs.nixlore.dev>
In-Reply-To: <557418@nixpkgs.nixlore.dev>
References: <557418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557418#issuecomment-5627298567
X-GitHub-Login: flacks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't mind machine contributions from competent folks, but I couldn't validate this myself since I used GNOME for testing and was affected by the Deskflow/wl-clipboard focus bug that still exists there. Nevertheless, it builds, doesn't seem to break existing compat, and fixes a real issue for someone where it works. So, if no other objections, and if it makes overlay configs a bit easier for someone, I see no harm here. Hopefully Hyprland gets missing portals implemented or otherwise when 1.27 comes along.
