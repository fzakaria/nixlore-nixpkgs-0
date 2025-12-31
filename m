From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: accept more symlink patterns for /etc/localtime
Date: Wed, 31 Dec 2025 09:12:06 +0000
Message-ID: <475466.c3701799350@nixpkgs.nixlore.dev>
In-Reply-To: <475466@nixpkgs.nixlore.dev>
References: <475466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475466#issuecomment-3701799350
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a recent-ish regression, i can confirm seeing these log lines in December and end of November, but not before.

Of course I don't change timezones that often, but if I had to guess I'd assume this was the 258 bump in 1c5d47dd782dd7e63d16978d4bc0c6065361bcd8 ?
