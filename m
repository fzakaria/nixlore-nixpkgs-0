From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fusepy removal
Date: Wed, 20 May 2026 22:52:56 +0000
Message-ID: <522340.c4503295821@nixpkgs.nixlore.dev>
In-Reply-To: <522340@nixpkgs.nixlore.dev>
References: <522340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522340#issuecomment-4503295821
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm the maintainer of `copyparty`. FUSE is only needed for the [`partyfuse` binary](https://github.com/9001/copyparty/blob/hovudstraum/bin/partyfuse.py), it would be fine to take that out with a note in the changelog.
