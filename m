From: "maartenberg" <maartenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.systemd-python: switch to systemdLibs
Date: Tue, 28 Jul 2026 12:15:22 +0000
Message-ID: <522372.c5104011005@nixpkgs.nixlore.dev>
In-Reply-To: <522372@nixpkgs.nixlore.dev>
References: <522372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522372#issuecomment-5104011005
X-GitHub-Login: maartenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: It seems that since this PR was merged the `systemd.journal.Reader` class doesn't work anymore, as reading messages from the journal only returns the empty dictionary `{}`.

I've opened https://github.com/NixOS/nixpkgs/issues/546650 for this.
