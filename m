From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybox: 0.2.2 -> 0.2.2-unstable-2026-01-03
Date: Wed, 25 Feb 2026 16:35:21 +0000
Message-ID: <487849.c3960516269@nixpkgs.nixlore.dev>
In-Reply-To: <487849@nixpkgs.nixlore.dev>
References: <487849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487849#issuecomment-3960516269
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is mostly good but I noticed that the scripts (from upstream) now depend on menu.xml being present, but there seems to be no default menu.xml file. I put a blank menu.xml in the user config directory, which seemed to get things to start, but at least running as a nested compositor, it segfaults quickly after starting. (edit: Unfortunately it seems to also segfault running on DRM/KMS directly... not sure what is happening off-hand.)

I suspect both issues would have to be taken upstream but it does make me a bit nervous. I guess there probably hasn't been a release in a while for good reason.
