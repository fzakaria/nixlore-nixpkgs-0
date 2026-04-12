From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ao3downloader: 2026.2.0 -> 2026.4.2, fix build
Date: Sun, 12 Apr 2026 21:55:24 +0000
Message-ID: <508916.r4095754777@nixpkgs.nixlore.dev>
In-Reply-To: <508916@nixpkgs.nixlore.dev>
References: <508916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508916#pullrequestreview-4095754777
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, took a deeper look at this. Seems like the Python 3.12/3.13/standard-imghdr issue is actually due to an issue with mobi. I put up a PR (https://github.com/NixOS/nixpkgs/pull/509388) to fix it, which should fix the build. Once that gets merged, if you want to edit this PR so that it just does the update and not the Python version change, that'd still be helpful
