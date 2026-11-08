From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blink-qt: use cacert bundle instead of vendored CA bundle
Date: Sun, 08 Nov 2026 07:57:49 +0000
Message-ID: <577808.c6718996814@nixpkgs.nixlore.dev>
In-Reply-To: <577808@nixpkgs.nixlore.dev>
References: <577808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577808#issuecomment-6718996814
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This isn't a good fix: certificates should be read from the system rather than from a package.

This was suggested by the tracking issue:

> Fix: Replace the file with a symlink to ${cacert}/etc/ssl/certs/ca-bundle.crt, or point the program at it.

If you think reading the system-wide certs would be better, I suggest you mention it there so more people are aware of this and proper discussion can happen.
