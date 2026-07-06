From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars: enable __structuredAttrs
Date: Mon, 06 Jul 2026 16:20:26 +0000
Message-ID: <538991.c4895101041@nixpkgs.nixlore.dev>
In-Reply-To: <538991@nixpkgs.nixlore.dev>
References: <538991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538991#issuecomment-4895101041
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'm various levels of confused: `__structuredAttrs` was enabled in https://github.com/NixOS/nixpkgs/pull/524049 and env variables were moved into `env` but now `__structuredAttrs` is still set but I have to add `env` anew and I don't see the git log entry where it changed.

Also, how does this even work in that "hybrid" state?
