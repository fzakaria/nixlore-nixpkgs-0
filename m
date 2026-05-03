From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.systems: various small performance improvements
Date: Sun, 03 May 2026 20:59:30 +0000
Message-ID: <514493.c4367161702@nixpkgs.nixlore.dev>
In-Reply-To: <514493@nixpkgs.nixlore.dev>
References: <514493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514493#issuecomment-4367161702
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added one last commit, to prevent going down a list of 18 conditionals when the cpus might be identical.
