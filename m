From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: Systemd unit-linking script rewrite for 60x speedups
Date: Sun, 18 Jan 2026 02:02:40 +0000
Message-ID: <479442.c3764668076@nixpkgs.nixlore.dev>
In-Reply-To: <479442@nixpkgs.nixlore.dev>
References: <479442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479442#issuecomment-3764668076
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh? The code may not literally be a line for line translation of the original bash, but I assure you I took care to have it output the exact same results as the bash. e.g. My `copy_or_create_link` function was intended to replicate the weird symlink behavior the bash code had, even though that behavior didn't really make sense to me (until I tested it later for fun and found it is necessary).

Anyway, I think I'm going to withdraw from this PR and leave it to others.
