From: "sithlord48" <sithlord48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deskflow: fix fd leaks in the Wayland wl-clipboard backend
Date: Wed, 09 Sep 2026 17:55:19 +0000
Message-ID: <557418.c5606366265@nixpkgs.nixlore.dev>
In-Reply-To: <557418@nixpkgs.nixlore.dev>
References: <557418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557418#issuecomment-5606366265
X-GitHub-Login: sithlord48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shymega  I agree, however we have removed support for wl-clipboard. If you are using the continuous or the next release (1.27.0) clipboard access will only be provided via the portals. Those using 1.26.0 on nix may have some value for such a patch
