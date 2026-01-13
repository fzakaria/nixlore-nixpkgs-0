From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: Systemd unit-linking script rewrite for 60x speedups
Date: Tue, 13 Jan 2026 14:46:05 +0000
Message-ID: <479442.c3744749807@nixpkgs.nixlore.dev>
In-Reply-To: <479442@nixpkgs.nixlore.dev>
References: <479442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479442#issuecomment-3744749807
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just bear in mind that rust std by default does not even include a json parser, so we’d need cargo … crates … nix build dependencies … rustc bootstrap … linked libraries …
