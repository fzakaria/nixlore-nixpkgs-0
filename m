From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: font selection menu in krita text tool menu not working
Date: Fri, 01 May 2026 04:32:01 +0000
Message-ID: <513984.c4357819399@nixpkgs.nixlore.dev>
In-Reply-To: <513984@nixpkgs.nixlore.dev>
References: <513984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513984#issuecomment-4357819399
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry you're right, it seems to be an another known issue that happens with qt 6.9+, and the devs just became aware of it

https://krita-artists.org/t/need-testing-for-krita-on-newer-qt-6-11-0/181549/5

Not much we can do here in nixpkgs, perhaps use appimage version for text tool. If it's something that's easy to fix maybe it will get fixed in the next few days
