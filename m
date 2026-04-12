From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ao3downloader: 2026.2.0 -> 2026.4.2, fix build
Date: Sun, 12 Apr 2026 16:54:21 +0000
Message-ID: <508916.c4231968160@nixpkgs.nixlore.dev>
In-Reply-To: <508916@nixpkgs.nixlore.dev>
References: <508916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508916#issuecomment-4231968160
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we're not sticking with the version of Python that ao3downloader officially supports, I wonder whether we might as well just swap to the unversioned `python3Packages` so that we stay in sync with nixpkgs. Currently that's an alias for `python313Packages`, so it's presently the same, but might be nicer moving forward. Thoughts?
