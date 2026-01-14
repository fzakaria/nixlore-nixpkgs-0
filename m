From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] NixOS: Systemd unit-linking script rewrite for 60x speedups
Date: Wed, 14 Jan 2026 12:32:58 +0000
Message-ID: <479442.c3749357536@nixpkgs.nixlore.dev>
In-Reply-To: <479442@nixpkgs.nixlore.dev>
References: <479442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479442#issuecomment-3749357536
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco Yeah sure, you can just rewrite the golang part and keep the interface, it should be reasonably straightforward. I marked all interesting bits with comments, maybe those should be preserved. Just make sure the semantics of e.g. the symlink function are the same, golang is a trivial wrapper around `symlinkat(2)`.
