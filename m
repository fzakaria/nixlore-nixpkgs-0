From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: goreleaser
Date: Tue, 27 Oct 2026 16:06:45 +0000
Message-ID: <579448.c6446998126@nixpkgs.nixlore.dev>
In-Reply-To: <579448@nixpkgs.nixlore.dev>
References: <579448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579448#issuecomment-6446998126
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, yes. I linked the issue in mango (which goreleaser uses to generate the manpage as far as I can tell) for that reason.
Considering mango already has PRs that address this, it may be viable to just wait it out.

Either way, his is still an issue we have, however, if at all, we may want to fix it before upstream does. I only noticed because it caused issues in some large-scale work I'm doing in nixpkgs' go tooling.
