From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3Packages.eventlet: relax greenlet
Date: Wed, 17 Sep 2025 16:07:42 +0000
Message-ID: <443710.c3303679062@nixpkgs.nixlore.dev>
In-Reply-To: <443710@nixpkgs.nixlore.dev>
References: <443710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443710#issuecomment-3303679062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah, it probably fails to build the c extension. Maybe we can patch or fix https://github.com/python-greenlet/greenlet/blob/master/setup.py#L135-L138 but I do that later.
