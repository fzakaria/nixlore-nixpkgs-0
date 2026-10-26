From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: 3.8.3 -> 3.9.0
Date: Mon, 26 Oct 2026 00:24:21 +0000
Message-ID: <578945.c6405480549@nixpkgs.nixlore.dev>
In-Reply-To: <578945@nixpkgs.nixlore.dev>
References: <578945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578945#issuecomment-6405480549
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@erictapen Do you think the new optional dependencies should be in `dependencies`? I would assume it's uncommon for people not to run radicale behind a reverse proxy, which seems to be the only use case for HTTP2.
