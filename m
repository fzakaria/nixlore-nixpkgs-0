From: "lonnywong" <lonnywong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tsshd: 0.1.9 -> 0.1.11
Date: Mon, 30 Nov 2026 08:35:02 +0000
Message-ID: <594923.c7273086598@nixpkgs.nixlore.dev>
In-Reply-To: <594923@nixpkgs.nixlore.dev>
References: <594923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594923#issuecomment-7273086598
X-GitHub-Login: lonnywong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ljxfstorm Thanks for the suggestions. I've made the requested changes:

- Replaced the local patch file with `fetchpatch`, applied only to v0.1.11.
- Updated the description to reference the `trzsz-ssh` (`tssh`) client.

And yes, I'd be happy to co-maintain the Nixpkgs packages. I maintain both tsshd and trzsz-ssh upstream, so I can help keep both packages up to date and ensure they remain compatible.
