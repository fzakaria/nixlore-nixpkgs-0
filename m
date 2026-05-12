From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzel: search for pixmaps in /run/current-system
Date: Tue, 12 May 2026 15:07:31 +0000
Message-ID: <519051.c4431913171@nixpkgs.nixlore.dev>
In-Reply-To: <519051@nixpkgs.nixlore.dev>
References: <519051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519051#issuecomment-4431913171
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not the way, it's just a bandaid fix over the real problem.

As per #428824 note that the only spec compliant pixmaps dir is exactly `/usr/share/pixmaps`

I fixed most of the offending packages already but as you can see there are still some left. The more correct solution is to fix the packaging so that we aren't using an unsupported directory to begin with.
