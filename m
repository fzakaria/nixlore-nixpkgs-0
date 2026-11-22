From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-olm: 1.10.1 -> 1.10.2
Date: Sun, 22 Nov 2026 10:40:16 +0000
Message-ID: <590652.c7077941836@nixpkgs.nixlore.dev>
In-Reply-To: <590652@nixpkgs.nixlore.dev>
References: <590652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590652#issuecomment-7077941836
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably can be fixed with `__darwinAllowLocalNetworking` since it's just the `checkPhase` that fails: 
`monitor_test.go:103: failed to listen on loopback: listen udp4 127.0.0.1:0: bind: operation not permitted`
