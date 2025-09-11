From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3lock, i3status: enable separateDebugInfo (for symbols/sources in gdb)
Date: Thu, 11 Sep 2025 19:57:29 +0000
Message-ID: <440916.c3282436430@nixpkgs.nixlore.dev>
In-Reply-To: <440916@nixpkgs.nixlore.dev>
References: <440916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440916#issuecomment-3282436430
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What would adding them to i3lock and i3status help with?

Let me re-iterate this part of my answer:

> These are two packages I use and am familiar with, so I figured I would start somewhere and get some experience with enabling debug infos for packages before attempting a treewide switch. Maybe I was thinking too small…? :)

Are you saying we can’t have debug symbols in i3status and i3lock proactively and we need to run into a problem first before it’s justified? I don’t think that’s reasonable.
