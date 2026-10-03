From: "zacharyarnaise" <zacharyarnaise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handlr: fix build with shared-mime-info 2.5
Date: Sat, 03 Oct 2026 10:00:02 +0000
Message-ID: <569391.c5968019119@nixpkgs.nixlore.dev>
In-Reply-To: <569391@nixpkgs.nixlore.dev>
References: <569391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569391#issuecomment-5968019119
X-GitHub-Login: zacharyarnaise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've opened a new PR #569649 to fix handlr-regex's build with the latest shared-mime-info through patching. I don't believe it's recommended to disable tests.
> 
> Regarding the original `handlr`, perhaps it's better to mark the package as broken? It would be possible to patch the source in a similar way, but I don't know if it's worth the effort.

@akirak Agreed, thanks for taking the time to provide a better fix.
I repurposed this PR to fix `handlr` instead of disabling the failing test, luckily `application/x-shellscript` is only referenced once so I believe this approach is acceptable.
