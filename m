From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmake: enable strictDeps, enable structuredAttrs
Date: Mon, 24 Aug 2026 23:19:00 +0000
Message-ID: <551850.c5402787904@nixpkgs.nixlore.dev>
In-Reply-To: <551850@nixpkgs.nixlore.dev>
References: <551850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551850#issuecomment-5402787904
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Truncates the doc path version suffix (un-)intentionally. Looks sane.

doc paths are now `share/doc/cmake-minimal-4.3.4` and `share/doc/cmake-4.3.4/` respectively. I'm not sure I'd want the full `pname` in there, but that's how it was before too.

Also checked explicitly that if I disable `separateDebugInfo` the CA hash for the output doesn't change for `cmakeMinimal`.
