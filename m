From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd/firefox: NixOS is bad at handling various memory overload situations; should be fixed in firefox, systemd and maybe other browsers; upstream bugs apply.
Date: Mon, 01 Sep 2025 17:19:18 +0000
Message-ID: <435587.c3242964718@nixpkgs.nixlore.dev>
In-Reply-To: <435587@nixpkgs.nixlore.dev>
References: <435587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435587#issuecomment-3242964718
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason that chromium gets killed faster than firefox is (from memory) that it adjusts the `oom_score_adj` for its workers, so they become an easy victim, since their state is recoverable.

If you want the same behavior from Firefox, go bark up their tree.
