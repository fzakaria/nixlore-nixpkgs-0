From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored OpenSSL libraries
Date: Fri, 16 Oct 2026 20:00:22 +0000
Message-ID: <570550.c6223624492@nixpkgs.nixlore.dev>
In-Reply-To: <570550@nixpkgs.nixlore.dev>
References: <570550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570550#issuecomment-6223624492
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main problem is that it is a game of whack-a-mole since we must rely upon two steps to occur: 1. upstream must bump openssl, then 2. nixpkgs must bump to the new version. It is generally preferred to just symlink our openssl if possible so that it just stays up-to-date. Otherwise I will be pinging you and it will be annoying.
