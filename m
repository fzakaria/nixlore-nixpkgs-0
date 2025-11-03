From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] python3Packages.curl-cffi:fix race condition that causes intermittent crash after pytest ends
Date: Mon, 03 Nov 2025 14:55:32 +0000
Message-ID: <457592.c3480970384@nixpkgs.nixlore.dev>
In-Reply-To: <457592@nixpkgs.nixlore.dev>
References: <457592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457592#issuecomment-3480970384
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this really the correct fix? the `conftest.py` doesn't contain any unit tests, but only helper functions. The log file you mentioned, has a coredump in it, so that seems like the most probable failure cause
