From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: remove xhtml1
Date: Fri, 14 Aug 2026 00:23:44 +0000
Message-ID: <545189.c5287918198@nixpkgs.nixlore.dev>
In-Reply-To: <545189@nixpkgs.nixlore.dev>
References: <545189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545189#issuecomment-5287918198
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There may not have been any consumers in nixpkgs itself, but I've been using it in my profile, so I'm disappointed to see it go purely on this basis.

It installs DTDs that can then be used by `xmllint --valid` to validate XHTML files, which I have a lot of.
