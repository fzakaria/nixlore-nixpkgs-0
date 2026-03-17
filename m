From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove use of `texlive.combine` in preparation for deprecation
Date: Tue, 17 Mar 2026 22:31:38 +0000
Message-ID: <500729.r3964062444@nixpkgs.nixlore.dev>
In-Reply-To: <500729@nixpkgs.nixlore.dev>
References: <500729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500729#pullrequestreview-3964062444
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks very good, just two things:
- use the top level schemes instead of `texlive.schemes`
- use the `texdoc` output instead of `doc` (just based on the variable name `TEXDOCDIR` and the `/share/texmf` choice)
Thanks!
