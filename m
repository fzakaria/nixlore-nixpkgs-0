From: "ulic-youthlic" <ulic-youthlic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: {h,ste}elix: Haskell grammar causes heap corruption
Date: Thu, 01 Oct 2026 12:28:44 +0000
Message-ID: <569011.c5931467815@nixpkgs.nixlore.dev>
In-Reply-To: <569011@nixpkgs.nixlore.dev>
References: <569011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569011#issuecomment-5931467815
X-GitHub-Login: ulic-youthlic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The purpose of creating this issue is that there are currently two ways to fix it:
- Use the `-fno-strict-aliasing` compilation flag when building the parser, and wait for an upstream update.
- Patch grammar.json to obtain the updated tree-sitter-haskell. However, note that the new tree-sitter-haskell changes some query formats, so this method requires patching `highlights.scm` and `tags.scm`.

I am not sure which approach is more appropriate, so I am using this issue to inquire.
