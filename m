From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freebsd: bootstrap files built with patchelf 0.19.2 hold a find, sed, tar, and xargs that FreeBSD cannot execute
Date: Mon, 09 Nov 2026 14:12:57 +0000
Message-ID: <584846.c6742178799@nixpkgs.nixlore.dev>
In-Reply-To: <584846@nixpkgs.nixlore.dev>
References: <584846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584846#issuecomment-6742178799
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see, patchelf 0.19.2 does in fact seem to be the version in that tarball. I definitely did not get the impression that that was the problem from reading your original post; it seemed like you were saying that the problem was that the files had been patchelfed while building the tarball.
