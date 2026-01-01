From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.pygame: rename to pygame-original, point to pygame-ce for Python >= 3.14
Date: Thu, 01 Jan 2026 16:11:27 +0000
Message-ID: <475917.c3703860314@nixpkgs.nixlore.dev>
In-Reply-To: <475917@nixpkgs.nixlore.dev>
References: <475917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475917#issuecomment-3703860314
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would drop brutalmaze instead if it not even supports python 3.13 by now.

It's caused by `cython_0` failure so it's part of a larger problem. I've seen other packages pin to 3.12 (e.g., `cockpit-zfs`) but I don't mind dropping it if you think that's better.
