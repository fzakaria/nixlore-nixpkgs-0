From: "tom-ricci" <tom-ricci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.goland: Xwayland does not work correctly, works in 25.05
Date: Mon, 22 Dec 2025 01:19:23 +0000
Message-ID: <467636.c3679904256@nixpkgs.nixlore.dev>
In-Reply-To: <467636@nixpkgs.nixlore.dev>
References: <467636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467636#issuecomment-3679904256
X-GitHub-Login: tom-ricci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNOME removed the X11 session entirely in 49, which is what 25.11 is on. Maybe you just need to add X11 to Jetbrains dependencies explicitly? Not sure what package(s) that would be
