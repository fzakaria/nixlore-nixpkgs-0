From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncthing: add guiPasswordFile option, add and move Syncthing tests
Date: Tue, 30 Sep 2025 16:54:32 +0000
Message-ID: <446197.c3353043339@nixpkgs.nixlore.dev>
In-Reply-To: <446197@nixpkgs.nixlore.dev>
References: <446197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446197#issuecomment-3353043339
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I should comment it out in this PR as well? Not sure.

I have no strong opinion on which way we move forward, but I don't think we should merge another syncthing PR before making `nix-build -A syncthing.tests` pass. That might be solved by disabling the test or fixing it.
