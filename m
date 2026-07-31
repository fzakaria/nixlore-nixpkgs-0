From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `$out/skills` vs `$out/share/$pname/skills`
Date: Fri, 31 Jul 2026 00:35:53 +0000
Message-ID: <547426.c5137776223@nixpkgs.nixlore.dev>
In-Reply-To: <547426@nixpkgs.nixlore.dev>
References: <547426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547426#issuecomment-5137776223
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also: what about a separate output for skills? Would that even make sense?

With CA derivations i would not mind this, but with input addressed derivations it will create a lot of duplicate archives in the cache that only store a markdown file. It is barely no extra cost to leave it in $out or $dev
