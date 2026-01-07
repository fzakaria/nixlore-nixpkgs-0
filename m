From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pantheon: screen recording does not work
Date: Wed, 07 Jan 2026 14:35:55 +0000
Message-ID: <476776.c3719166499@nixpkgs.nixlore.dev>
In-Reply-To: <476776@nixpkgs.nixlore.dev>
References: <476776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476776#issuecomment-3719166499
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless there was another issue & recent fix for this in 25.11, then the removal of `xdg-desktop-portal-pantheon` also also caused my display refresh rate to get reset to 60hz on every launch. The confirmation dialogue for making changes to display settings also no longer appears, making it annoying to fix the above. Re-adding `xdg-desktop-portal-pantheon` fixed both of these issues.
