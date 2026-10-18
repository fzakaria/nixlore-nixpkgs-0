From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] okular: add mobile version
Date: Sun, 18 Oct 2026 07:17:43 +0000
Message-ID: <575303.c6247052832@nixpkgs.nixlore.dev>
In-Reply-To: <575303@nixpkgs.nixlore.dev>
References: <575303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575303#issuecomment-6247052832
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not really. Both plasma desktop and [mobile](https://invent.kde.org/devinlin/plasma-phone-components/-/blob/a8e75ddbe2a301a08178d26b0c7b19cfa53ac752/bin/plasma-mobile.desktop.cmake#L4) have XDG_CURRENT_DESKTOP=KDE so it would be indistinguishable for OnlyShowIn. ~And also it wouldn't fix mime association.~ (looks like it would, but not sure any launcher would do the same)
