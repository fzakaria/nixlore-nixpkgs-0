From: "arpd" <arpd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [25.11] direnv: build failure on darwin due to test-fish failure
Date: Thu, 30 Apr 2026 22:31:51 +0000
Message-ID: <507531.c4356608045@nixpkgs.nixlore.dev>
In-Reply-To: <507531@nixpkgs.nixlore.dev>
References: <507531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507531#issuecomment-4356608045
X-GitHub-Login: arpd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@avrahamappel-humi Huh, so I can launch zsh in the various ways mentioned in #513543, but the direnv test continues to hang.
I haven't been able to make zsh hang on its own. According to my `flake.lock`, my zsh is from `nixpkgs-unstable` with the latest revision I'm able to grab: `ebc08544afa77957cc348ba72dc490ec73b87f68`.
The `direnv` zsh test hangs every time, but I've not seen anything else have this issue.
