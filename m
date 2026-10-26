From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: 3.8.3 -> 3.9.0
Date: Mon, 26 Oct 2026 10:21:57 +0000
Message-ID: <578945.c6413672358@nixpkgs.nixlore.dev>
In-Reply-To: <578945@nixpkgs.nixlore.dev>
References: <578945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578945#issuecomment-6413672358
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good question, in general I always try to stick to the pyproject.toml file as close as possible. I think it's good that we have pypi as a reference index, less decisions that way.
In the specific case that's something I'd handle on a per-need basis; If users are using it without an reverse proxy *and* miss HTTP2, it's easy for them to propose an override of the package in the module, similar to how Weblate does it.
