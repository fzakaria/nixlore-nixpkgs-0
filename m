From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Plasma 6.5
Date: Sat, 20 Sep 2025 21:46:37 +0000
Message-ID: <444055.c3315280647@nixpkgs.nixlore.dev>
In-Reply-To: <444055@nixpkgs.nixlore.dev>
References: <444055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444055#issuecomment-3315280647
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... in HDR mode all surfaces with transparency are way too bright, as if they had a paper white layer between them and whatever is behind. This was not the case before the beta, and it makes e.g. the desktop context menu pretty much unreadable in dark mode (with menu transparency turned on in Colors & Themes > Application Style > Breeze > Configure Style). Plasma panels and widgets are also affected.

But if I try to take a screenshot they show up as expected (then again IIRC kwin force everything into SDR for the screen capture APIs).

EDIT: This seems to match what is described in https://bugs.kde.org/show_bug.cgi?id=502651
