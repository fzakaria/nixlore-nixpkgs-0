From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] zotero: 7.0.30 -> 8.0.2, build from source
Date: Wed, 11 Feb 2026 19:07:02 +0000
Message-ID: <483099.c3886373229@nixpkgs.nixlore.dev>
In-Reply-To: <483099@nixpkgs.nixlore.dev>
References: <483099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483099#issuecomment-3886373229
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please rebase

Done.

> Hi, congrats! Were you aware that Zotero 7 was already buildable from source using Nix in: https://github.com/camillemndn/zotero-nix or did you have to start from scratch?

No, I had no idea and started from scratch. Thanks for the link and your work!

> [...] except maybe the update script which assumes that all latest versions of each dependencies are compatible with each other, you could use something like mine if you want.

@camillemndn I don't quite get what you mean. I get the main repo and its submodules, which checks out all the submodules at their right commit. This should lead to compatible dependencies on updates? I also see that the submodules are frequently updated, and in particular before git tags/releases.
The only "impure" thing regarding dependencies is that I re-use pdfjs from pdf-worker in pdf-reader, which might be on a different revision. This currently works in practice and I'd leave it as is until it leads to problems.
