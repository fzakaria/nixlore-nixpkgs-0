From: "an1nf" <an1nf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deluge: fix generic launcher without setuptools
Date: Wed, 05 Aug 2026 02:38:12 +0000
Message-ID: <549078.c5186893137@nixpkgs.nixlore.dev>
In-Reply-To: <549078@nixpkgs.nixlore.dev>
References: <549078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549078#issuecomment-5186893137
X-GitHub-Login: an1nf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm I just discovered #540545. Seems a different workaround is already merged in #546761 ?

Right, #546761 fixed the pluginmanagerbase.py issue from #540545. This one's separate: ui_entry.py still checks for the setuptools distribution itself, even with pkg_resources available. Different bug, still needed.
