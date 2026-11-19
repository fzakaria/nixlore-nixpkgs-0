From: "LRFLEW" <LRFLEW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kdePackages.itinerary
Date: Thu, 19 Nov 2026 04:24:02 +0000
Message-ID: <590210.c6999634185@nixpkgs.nixlore.dev>
In-Reply-To: <590210@nixpkgs.nixlore.dev>
References: <590210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/590210#issuecomment-6999634185
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've narrowed down the issue to 7453ee47a0d0e5be3ee4fe1c465ad171dc73892d, which was introduced with #587777. If I were to guess, I think the issue is *most likely* caused by the switch from `NIXPKGS_QML_SEARCH_PATHS` to `QML2_IMPORT_PATH`, though I'm not sure where to begin with fixing it.
