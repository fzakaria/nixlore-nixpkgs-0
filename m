From: "ajgon" <ajgon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatsie: 5.0.0 -> 6.2.0
Date: Sun, 06 Sep 2026 17:45:00 +0000
Message-ID: <507361.c5561008393@nixpkgs.nixlore.dev>
In-Reply-To: <507361@nixpkgs.nixlore.dev>
References: <507361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507361#issuecomment-5561008393
X-GitHub-Login: ajgon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whatsie 6.0 removed libnotify-qt completely, in favor of M2 notifications https://github.com/keshavbhatt/whatsie/commit/f2b1d10a82667f2f3aecce8978b97ae8c0df8409 . I bumped to most recent 6.0.3 version and adapted to that.

Just to be transparent - since QT is completely out of my area of expertise, I helped myself with AI a bit, to make this thing to compile (especially with huspell dictionaries, where I instructed AI to mimic zapzap behavior). However changes are small enough, it shouldn't affect anything. I built the package myself and it works for me, but I want to keep the things clear.
