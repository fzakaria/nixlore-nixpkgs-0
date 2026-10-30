From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] z3: 5.1.0 -> 5.3.2
Date: Fri, 30 Oct 2026 00:28:16 +0000
Message-ID: <579961.c6511837822@nixpkgs.nixlore.dev>
In-Reply-To: <579961@nixpkgs.nixlore.dev>
References: <579961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579961#issuecomment-6511837822
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries, AFAIK we were mostly trying to do the same thing but you're definitely going further than I had time for. Feel free to borrow (or point your LLM of choice) at any of it.

We probably should at least fix z3-tptp as part of this and replace the seds with substituteInPlace if it's not looking for a regex.
