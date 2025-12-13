From: "tom-ricci" <tom-ricci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains.goland: Xwayland does not work correctly, works in 25.05
Date: Sat, 13 Dec 2025 19:37:31 +0000
Message-ID: <467636.c3649741852@nixpkgs.nixlore.dev>
In-Reply-To: <467636@nixpkgs.nixlore.dev>
References: <467636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467636#issuecomment-3649741852
X-GitHub-Login: tom-ricci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here, although I also noticed windows positioned by the IDE (e.g., find menu, actions menu, etc) weren't aligned in the middle of the monitor which the IDE was opened in, but rather aligned with the edge between my right and left monitor (i.e., half of the window was on one monitor and half was on another).

Setting `forceWayland` to true fixed the cursor and window positioning issue, however the IDE started using KDE's default window decorations for some reason (I am on GNOME) and the scaling issue was still present.

Switching back to warbler worked for me
