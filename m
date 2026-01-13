From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: Systemd unit-linking script rewrite for 60x speedups
Date: Tue, 13 Jan 2026 14:45:02 +0000
Message-ID: <479442.c3744743674@nixpkgs.nixlore.dev>
In-Reply-To: <479442@nixpkgs.nixlore.dev>
References: <479442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479442#issuecomment-3744743674
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I used golang because I personally think it’s the ideal language for nixpkgs build scripts (good runtime, awesome stdlib, fast compilation & binaries, lots of systems supported), but if we don’t want to have it in the system closure I could also be convinced to rewrite it to rust std.
