From: "crertel" <crertel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tidal-cycles-full: necessary sc3plugins missing
Date: Wed, 23 Sep 2026 19:38:59 +0000
Message-ID: <566278.c5801636045@nixpkgs.nixlore.dev>
In-Reply-To: <566278@nixpkgs.nixlore.dev>
References: <566278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/566278#issuecomment-5801636045
X-GitHub-Login: crertel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed with repro steps:

1. Run `nix-shell -p tidal-cycles-full`
2. Open tmux with two panes
3. In pane 1, run `superdirt-start`
4. In pane 2, run `tidal-cycles`
5. In pane 2, enter `d1 $ sound "crow"`, enjoy bird noise.
5. In pane 2, enter `d1 $ sound "supersquare"`, observe failure.

Thank you for the report @darq !
