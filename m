From: "JustScreaMy" <JustScreaMy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: octaveFull: dumped core on undocking/moving widget
Date: Thu, 17 Sep 2026 09:38:13 +0000
Message-ID: <564121.c5712214895@nixpkgs.nixlore.dev>
In-Reply-To: <564121@nixpkgs.nixlore.dev>
References: <564121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564121#issuecomment-5712214895
X-GitHub-Login: JustScreaMy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I just tried it, and it still crashes even without any custom packages.

After some searching, I found this Octave bug report, which looks like the same issue: https://savannah.gnu.org/bugs/?65491. According to the latest comment, the crash still happens on KDE Plasma with Octave 10.2.1 and 11, so it might be specific to KDE Plasma (and possibly an upstream Octave/Qt bug rather than a packaging issue).
