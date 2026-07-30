From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutter: downstream patch breaks mutter, crash when locking screen
Date: Thu, 30 Jul 2026 20:35:33 +0000
Message-ID: <541689.c5135999182@nixpkgs.nixlore.dev>
In-Reply-To: <541689@nixpkgs.nixlore.dev>
References: <541689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541689#issuecomment-5135999182
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch you referenced has been included in mutter 50.3. There has also been [another patch](https://gitlab.gnome.org/GNOME/mutter/-/commit/e33ae1b90eb6c866250cc627be0830893a3be1b9) to the affected function, also included in mutter 50.3.

In case you can halfway reliably reproduce the issue, would you mind testing if the issue persists with mutter 50.3? The update to mutter 50.3 is included in the GNOME 50.3 PR: https://github.com/NixOS/nixpkgs/pull/543345.
