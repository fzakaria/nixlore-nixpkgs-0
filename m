From: "bdura" <bdura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] microcad: support darwin
Date: Thu, 10 Sep 2026 20:39:31 +0000
Message-ID: <561986.c5625130613@nixpkgs.nixlore.dev>
In-Reply-To: <561986@nixpkgs.nixlore.dev>
References: <561986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561986#issuecomment-5625130613
X-GitHub-Login: bdura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review!

Note that version `0.5.1` was [released yesterday](https://codeberg.org/microcad/microcad/releases) but I'm not sure we want to do a version bump in the same PR.

I'm also happy to setup a [`passthru.updateScript`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates) but again I don't know if it should land in that PR. Let me know what you think.
