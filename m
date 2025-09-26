From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde-plasma-6.4.5: crash
Date: Fri, 26 Sep 2025 15:06:21 +0000
Message-ID: <442630.c3339093404@nixpkgs.nixlore.dev>
In-Reply-To: <442630@nixpkgs.nixlore.dev>
References: <442630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442630#issuecomment-3339093404
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is now an upstream workaround in plasma-workspace.
[https://invent.kde.org/plasma/plasma-workspace/-/commit/30273fb2afcc6e304951c8895bb17d38255fed39](https://invent.kde.org/plasma/plasma-workspace/-/commit/30273fb2afcc6e304951c8895bb17d38255fed39)
Applying that via an overlay fixed the issue for me.
