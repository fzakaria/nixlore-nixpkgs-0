From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catalyst: fix build on x86_64-darwin
Date: Thu, 09 Oct 2025 17:31:40 +0000
Message-ID: <450241.c3386877487@nixpkgs.nixlore.dev>
In-Reply-To: <450241@nixpkgs.nixlore.dev>
References: <450241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450241#issuecomment-3386877487
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can disable the failing test, just curious about the root cause of the abi test failing. (who bring in those unexpected symbols)
Note that catalyst is not broken on aarch64-darwin.
