From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: finamp: add aarch64 support
Date: Wed, 01 Apr 2026 06:42:27 +0000
Message-ID: <503742.c4167895555@nixpkgs.nixlore.dev>
In-Reply-To: <503742@nixpkgs.nixlore.dev>
References: <503742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503742#issuecomment-4167895555
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a commit with `libisar` packaged that can be used as a build input in `finamp`: https://github.com/azban/nixpkgs/commit/5b952efb8d39f744855a08cdda08f513c89933d7

Although I'm wondering if https://github.com/isar-community/isar-community/pull/120 will fix the build such that the extra steps in https://github.com/UnicornsOnLSD/finamp/pull/1484 wouldn't be required. We should maybe wait to see if it's worth packaging `libisar` and going that route.
