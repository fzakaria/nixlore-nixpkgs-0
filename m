From: "GiggleSquid" <GiggleSquid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robotframework: 7.4.2 -> 7.5.1
Date: Wed, 11 Nov 2026 18:08:34 +0000
Message-ID: <586468.c6803565991@nixpkgs.nixlore.dev>
In-Reply-To: <586468@nixpkgs.nixlore.dev>
References: <586468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586468#issuecomment-6803565991
X-GitHub-Login: GiggleSquid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discovered that `test_with_detached_io_buffer` is failing due to an upstream python issue
see: https://github.com/python/cpython/issues/160427

I think this will have to be paused until https://github.com/python/cpython/pull/161450 & https://github.com/python/cpython/pull/161449 make it into a tag

Alternatively we could disable that test for now, what's your opinion?
