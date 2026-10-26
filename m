From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lasuite-docs: 5.7.0 -> 6.0.4
Date: Mon, 26 Oct 2026 14:20:42 +0000
Message-ID: <572618.c6418355679@nixpkgs.nixlore.dev>
In-Reply-To: <572618@nixpkgs.nixlore.dev>
References: <572618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572618#issuecomment-6418355679
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixos-release-managers this is a clear example of a breaking change (requires manual intervention to upgrade), yet I need to request an exception: upstream doesn't offer maintained release branches which is why we can only go forward. This package is usually to be consumed from unstable anyways since the Python dependencies become impossible to backport at some point.

I'd like to at least ship 6.0 in 26.11 though: if people are actually running this on stable we might destroy their migration path if the legacy parts are removed in a v7 that might end up in 27.05.
