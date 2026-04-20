From: "bvngee" <bvngee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.qt6ct: KDE theming support missing
Date: Mon, 20 Apr 2026 03:07:36 +0000
Message-ID: <489021.c4277589143@nixpkgs.nixlore.dev>
In-Reply-To: <489021@nixpkgs.nixlore.dev>
References: <489021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489021#issuecomment-4277589143
X-GitHub-Login: bvngee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that you do need to apply the patch to Ilya's fork in order to get any benefit from it (It allows me to select the `Breeze Dark (KColorScheme)` color scheme option, which finally applies correctly to all QT and KDE apps, even at runtime!). I'm getting the package from `nur.repos.ilya-fedin.qt6ct`, but it's just the same "shenanigans" patch applied to qt6ct 0.11 as mentioned above, i.e. basically all the MR's in [trialuser/qt6ct](https://www.opencode.net/trialuser/qt6ct/-/merge_requests/). Highly recommend for any TWM users!! The QT theming has never been this consistent before.
