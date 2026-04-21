From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] p7zip{,-rar}: swap build with symlinks to _7zz{,-rar}
Date: Tue, 21 Apr 2026 09:57:37 +0000
Message-ID: <511832.c4287601243@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832#issuecomment-4287601243
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The tests only work with p7zip-plugins from the p7zip package

https://src.fedoraproject.org/rpms/python-extractcode/blob/rawhide/f/python-extractcode.spec#_31

From fedora, maybe we do delete/skip the tests.
I'm going to check if extractcode works generally but there could be instability for consumers considering p7zip and 7zz behaviour isn't identical (as demonstrated by the tests)
