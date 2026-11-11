From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-gallery-app: 3.2.1 -> 3.2.2
Date: Wed, 11 Nov 2026 16:06:07 +0000
Message-ID: <585675.c6800791966@nixpkgs.nixlore.dev>
In-Reply-To: <585675@nixpkgs.nixlore.dev>
References: <585675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585675#issuecomment-6800791966
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [!CAUTION]
> > A test defined in `passthru.tests` did not pass.

<del>Because there is no log of this in r-ryantm's message, I'm gonna assume this was run on a state that didn't yet include #582396…</del>

Edit: Nvm, that one *added* that VM test to `lomiri.lomiri-gallery-app.passthru.tests` to avoid regressions in the *future*, so it wouldn't have failed here if the fix to it wasn't present…

Nonetheless: Not enough information, `lomiri.lomiri-gallery-app.passthru.tests` WorksForMe™️. :confused:
