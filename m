From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport_18: fix build by pinning Go 1.26
Date: Tue, 10 Nov 2026 09:37:20 +0000
Message-ID: <585741.c6763986125@nixpkgs.nixlore.dev>
In-Reply-To: <585741@nixpkgs.nixlore.dev>
References: <585741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585741#issuecomment-6763986125
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even when we update teleport, we will still want to pin the Go version and bump it manually, so that a future sweep similar to #570062 doesn’t break it.
