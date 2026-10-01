From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comrade: init at 0.2.2
Date: Thu, 01 Oct 2026 21:36:10 +0000
Message-ID: <568656.c5941128643@nixpkgs.nixlore.dev>
In-Reply-To: <568656@nixpkgs.nixlore.dev>
References: <568656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568656#issuecomment-5941128643
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @dvn0 please declare libdht as a Linux only package in `meta.platforms`, with a comment saying the build and install phases probably just need a bit of adaptation. Please do it in a separate commit to the `comrade` init commit.

Done. ~~I also declared comrade as linux only in its meta.platforms and added a note about libdht.~~ edit: reverted that part because unnecessary
