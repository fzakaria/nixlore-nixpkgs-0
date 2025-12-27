From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python314Packages.numpy: fix build with python3.14.1
Date: Sat, 27 Dec 2025 17:11:05 +0000
Message-ID: <474476.c3694101694@nixpkgs.nixlore.dev>
In-Reply-To: <474476@nixpkgs.nixlore.dev>
References: <474476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474476#issuecomment-3694101694
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR happened way too fast and it would have been nice if I had been given more then 24 hours to respond to it.

Yes, but we need to pass this PR to rebuild on a large scale on Hydra to determine whether there are other major problems. This is just a change in a single test and has been approved by upstream, so it's very unlikely to cause any issues.
