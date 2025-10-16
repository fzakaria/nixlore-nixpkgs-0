From: "sirdharma" <sirdharma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: cursor theme is not passed through to steam
Date: Thu, 16 Oct 2025 12:40:41 +0000
Message-ID: <437281.c3410716098@nixpkgs.nixlore.dev>
In-Reply-To: <437281@nixpkgs.nixlore.dev>
References: <437281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437281#issuecomment-3410716098
X-GitHub-Login: sirdharma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apologize for re-opening a closed issue, but I am experiencing the same problem: my cursor changes size (becomes smaller) when hovering over the Steam window  and the cursor used over links is different (it looks like a hand with a finger pointing to the left - I do not seem to being able to screenshot it).

Steam is installed with `programs.steam.enable=true;` and I am using Cosmic (but I had the same issue with Plasma before I switched to Cosmic).

I should also mention that I have added `xsettingsd` and `xorg.xrdb` to `environment.systemPackages` (as per this thread: https://discourse.nixos.org/t/system-cursor-theme-and-scaling-not-being-followed-by-some-apps-system-packages-flatpak/49917/2) but it has not helped.

Is that related? Is there anything I can do to help?
