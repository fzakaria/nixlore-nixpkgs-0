From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catalyst: fix build on x86_64-darwin
Date: Thu, 09 Oct 2025 17:35:19 +0000
Message-ID: <450241.c3386888449@nixpkgs.nixlore.dev>
In-Reply-To: <450241@nixpkgs.nixlore.dev>
References: <450241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450241#issuecomment-3386888449
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can disable the failing test, just curious about the root cause of the abi test failing. (who bring in those unexpected symbols) Note that catalyst is not broken on aarch64-darwin.

Probably the only way to know is to build locally with `--keep-failed` to check the log for which symbols it’s unexpectedly finding.
