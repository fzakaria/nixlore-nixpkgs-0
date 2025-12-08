From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Mon, 08 Dec 2025 19:36:03 +0000
Message-ID: <432529.c3628704593@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#issuecomment-3628704593
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also given the whole subject a thought, and concluded the whole thing could be a lot simpler, very much along the lines of what @Roberth proposed.

What's really to standardise is each namespace and type of interface, not the mechanism. Because the mechanism is actually just global module options, and what we haven't formally settled is whether and how exactly certain behaviors should be communicated via e.g. `config.backup.<subtree>.<name>` (where `<subtree>` is currently to be `instances`, but maybe we can find something more concise and self-explanatory).

So maybe this is not required to be an RFC at all, and we could just start with a concrete use case, such as @lassulus did with secrets?
