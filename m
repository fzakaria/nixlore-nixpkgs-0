From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: drop packages unmaintained upstream
Date: Mon, 16 Feb 2026 07:49:58 +0000
Message-ID: <490832.c3906940357@nixpkgs.nixlore.dev>
In-Reply-To: <490832@nixpkgs.nixlore.dev>
References: <490832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490832#issuecomment-3906940357
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gobang has auth-relevant vulnerabilities, so yes, but your summary contradicts your details.

icebreaker will sooner or later turn out to be an easily DDoSable server, so OK.

For image_roll counting _regex inefficiency_ against a package that has no reason to use adversarial regexps is just sloppy. And image handling comes from system GTK4 anyway?

Note that documented use of hmmm limits how funny the input can be BTW, so any problems that are found later need to be reachable to matter (maybe pasting adversarial text from a webpage leading to an an actual code execution, although that's hard to achieve with Rust)

Overall, dropping something unavoidably network+auth makes sense, but the vulnerability overview provided is not a meaningful overview.
