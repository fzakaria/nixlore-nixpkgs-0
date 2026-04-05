From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: restore removing precompiled files
Date: Sun, 05 Apr 2026 13:57:23 +0000
Message-ID: <506952.c4188930551@nixpkgs.nixlore.dev>
In-Reply-To: <506952@nixpkgs.nixlore.dev>
References: <506952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506952#issuecomment-4188930551
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do we need to put in this patch if we don't need to remove them?

My opinion in this matter is that if it works then we shouldn't touch it.

We have to download and store the files in either case.

There is no performance or storage difference between this. i.e. it's a pointless check that just has the potential to go wrong if upstream changes.
