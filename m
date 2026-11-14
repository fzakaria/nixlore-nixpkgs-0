From: "hmac" <hmac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] naja: skip test that fails on zlib 1.3.2
Date: Sat, 14 Nov 2026 16:22:03 +0000
Message-ID: <588231.c6880566695@nixpkgs.nixlore.dev>
In-Reply-To: <588231@nixpkgs.nixlore.dev>
References: <588231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588231#issuecomment-6880566695
X-GitHub-Login: hmac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't done a lot of manual testing on this, so it's possible this is a real functional breakage. But the change is from throwing one type of exception to throwing another, and it only happens when parsing an invalid gzip file, so I would hope the actual impact is minimal. I notice we're packaging quite an old version of naja so I'll see if we can bump it and perhaps that resolves this test problem for us.
