From: "libewa" <libewa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtinput-portal: init at unstable-2026-10-14
Date: Sat, 28 Nov 2026 17:26:16 +0000
Message-ID: <594620.c7243015496@nixpkgs.nixlore.dev>
In-Reply-To: <594620@nixpkgs.nixlore.dev>
References: <594620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594620#issuecomment-7243015496
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another problem arose: I need to modify `share/xdg-desktop-portal/niri-portals.conf`. Currently, it's a link to `${pkgs.niri}/share/xdg-desktop-portal/niri-portals.conf`.
