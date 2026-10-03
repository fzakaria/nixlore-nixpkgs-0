From: "strangeglyph" <strangeglyph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] fluxer-server: init at 0-unstable-2026-10-25
Date: Sat, 03 Oct 2026 17:50:09 +0000
Message-ID: <569846.c5971834341@nixpkgs.nixlore.dev>
In-Reply-To: <569846@nixpkgs.nixlore.dev>
References: <569846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569846#issuecomment-5971834341
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the licensing, there are two things where I am not sure how they're usually resolved in nixpkgs:

- fluxer_app_proxy: mostly under agpl3plus, but contains some assets under different licenses. I have used the AND combinator for now, but I'm not sure if that's the right option when different files are under different licenses
- fluxer_static: similar situation but also the list of extra licenses is pretty long (lots of different language dictionaries under different licenses) and they might change a lot upstream as i18n progresses; do we just manually keep the list in sync?
