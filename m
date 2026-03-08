From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchtorrent: fix single-file torrents
Date: Sun, 08 Mar 2026 00:27:47 +0000
Message-ID: <497402.c4017740051@nixpkgs.nixlore.dev>
In-Reply-To: <497402@nixpkgs.nixlore.dev>
References: <497402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497402#issuecomment-4017740051
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I stole a bit of your code but I:

1. Re-generated the torrent without any trackers.
2. Added a single explicit test case instead of parameterized test cases, because we're really only testing one thing.
3. Left the tests that warn disabled.

I also fixed a bug where failing tests would fail to report their failure and silently succeed (found running the tests on master and wondering why they were succeeding when they should have been reproducing a bug...).
