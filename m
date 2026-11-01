From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {super,prusa}-slicer: split package definitions
Date: Sun, 01 Nov 2026 19:39:49 +0000
Message-ID: <581801.c6562897777@nixpkgs.nixlore.dev>
In-Reply-To: <581801@nixpkgs.nixlore.dev>
References: <581801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581801#issuecomment-6562897777
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...I thought I was done messing around with this, but I've just spotted the commit being used for nanosvg -- https://github.com/fltk/nanosvg/commit/abcd277ea45e9098bed752cf9c6875b533c0892f -- doesn't actually belong to the repository it's claiming to be cloned from.

I want to work out what's going on there before this gets merged!
